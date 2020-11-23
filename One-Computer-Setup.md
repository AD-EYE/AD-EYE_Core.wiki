# One Computer Setup

This guide provides the steps to establish a One Computer Setup, which consists of doing a GPU passthrough (or PCI passthrough) and setup a Virtual Machine that will run on the isolated GPU. 

Essentially, with the PCI passthrough, one of the GPUs is isolated from the NVIDIA driver and a dummy driver is loaded there instead. 

For its part, the VM allows to have 2 OS running on the same computer at the same moment, with great graphic performance (it is not always the case with standard virtual machines without GPU passthrough).

_**WARNING : Before attempting anything further, we highly recommend to read this guide in its entirety and the links in the references section.**_

## Specifications

This guide has been tested with the following machine:
- AMD Ryzen Threadripper 2950X 16-Core
- 64 GB of RAM
- 2x NVidia RTX 2080Ti
- Ubuntu 16.04
- Windows 10 for the virtual Machine

## GPU Isolation

Before doing anything, update BIOS to latest available version.

Then, in BIOS :
- Disable all raid configuration (in Advanced -> AMD PBS)
- Enable Enumarate all IOMMU in IVRS (in Advanced -> AMD PBS)
- Turn on VT-d / SVM Mode (in advanced -> CPU Configuration)

***

### NVidia settings

First of all, attach one monitor to a GPU, and another monitor to the **other** GPU.
Then go to the NVidia settings by typing `sudo gksu nvidia-settings` (the "sudo" is important as we'll change the configuration of the X-server). 

Go to the X server Display configuration. Enable the screen connected to the second GPU. Activate the Xinerama setting.

Before continuing, Ubuntu should show the display on both monitors.

***

### Enabling IOMMU

First, enable IOMMU by modifying the GRUB config: `sudo nano /etc/default/grub`

and edit it to match: 
- `GRUB_CMDLINE_LINUX_DEFAULT="amd_iommu=on iommu=pt kvm_amd.npt=1"` if you run on an AMD CPU
- `GRUB_CMDLINE_LINUX_DEFAULT="quiet splash intel_iommu=on vfio_iommu_type1.allow_unsafe_interrupts=1 pcie_acs_override=downstream` if you run on an Intel CPU

afterwards use: `sudo update-grub` and reboot your system.

Afterwards one can verify if iommu is enabled: 
`dmesg |grep AMD-Vi` (for AMD CPU)
`dmesg | grep -i iommu` (for Intel CPU)

***

### Identification of the guest GPU

To list all the IOMMU Groups and devices, run the following command:

`find /sys/kernel/iommu_groups -type l`

You should get an output of this type:

``` 
/sys/kernel/iommu_groups/7/devices/0000:00:15.1
/sys/kernel/iommu_groups/7/devices/0000:00:15.0
/sys/kernel/iommu_groups/15/devices/0000:03:00.0
/sys/kernel/iommu_groups/5/devices/0000:00:14.2
/sys/kernel/iommu_groups/5/devices/0000:00:14.0
/sys/kernel/iommu_groups/13/devices/0000:01:00.2
/sys/kernel/iommu_groups/13/devices/0000:01:00.0
/sys/kernel/iommu_groups/13/devices/0000:01:00.3
/sys/kernel/iommu_groups/13/devices/0000:01:00.1
/sys/kernel/iommu_groups/3/devices/0000:00:08.0
/sys/kernel/iommu_groups/11/devices/0000:00:1c.0
/sys/kernel/iommu_groups/1/devices/0000:00:01.0
/sys/kernel/iommu_groups/8/devices/0000:00:16.0
/sys/kernel/iommu_groups/16/devices/0000:04:00.0
/sys/kernel/iommu_groups/6/devices/0000:00:14.3
/sys/kernel/iommu_groups/14/devices/0000:02:00.2
/sys/kernel/iommu_groups/14/devices/0000:02:00.0
/sys/kernel/iommu_groups/14/devices/0000:02:00.3
/sys/kernel/iommu_groups/14/devices/0000:02:00.1
/sys/kernel/iommu_groups/4/devices/0000:00:12.0
/sys/kernel/iommu_groups/12/devices/0000:00:1f.0
/sys/kernel/iommu_groups/12/devices/0000:00:1f.5
/sys/kernel/iommu_groups/12/devices/0000:00:1f.3
/sys/kernel/iommu_groups/12/devices/0000:00:1f.4
/sys/kernel/iommu_groups/2/devices/0000:00:01.1
/sys/kernel/iommu_groups/10/devices/0000:00:1b.0
/sys/kernel/iommu_groups/0/devices/0000:00:00.0
/sys/kernel/iommu_groups/9/devices/0000:00:17.0
```
OR 

`(for d in /sys/kernel/iommu_groups/*/devices/*; do n=${d#*/iommu_groups/*}; n=${n%%/*}; printf 'IOMMU Group %s ' "$n"; lspci -nns "${d##*/}"; done;) | grep NVIDIA`

You should get an output of this type:

```
IOMMU Group 16 0a:00.0 VGA compatible controller [0300]: NVIDIA Corporation Device [10de:1e04] (rev a1)
IOMMU Group 16 0a:00.1 Audio device [0403]: NVIDIA Corporation Device [10de:10f7] (rev a1)
IOMMU Group 16 0a:00.2 USB controller [0c03]: NVIDIA Corporation Device [10de:1ad6] (rev a1)
IOMMU Group 16 0a:00.3 Serial bus controller [0c80]: NVIDIA Corporation Device [10de:1ad7] (rev a1)
IOMMU Group 34 42:00.0 VGA compatible controller [0300]: NVIDIA Corporation Device [10de:1e04] (rev a1)
IOMMU Group 34 42:00.1 Audio device [0403]: NVIDIA Corporation Device [10de:10f7] (rev a1)
IOMMU Group 34 42:00.2 USB controller [0c03]: NVIDIA Corporation Device [10de:1ad6] (rev a1)
IOMMU Group 34 42:00.3 Serial bus controller [0c80]: NVIDIA Corporation Device [10de:1ad7] (rev a1)
```

**I would recommend to store this output into a text file, so you won't have to run this command multiple times.**

_**Every device group must be passed through together. A passthrough of only one of the devices will not work.**_
Each GPU typically also has an audio device associated with it that must also "passed through". In the latest NVidia GPUs, like the RTX2000 series, you will also see a USB bus manager. That is due to the USB-c port on the GPU.

If the iommu grouping is not successful we need to apply acs patch. [Click here for instructions](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Instructions-for-applying-the-acs-patch)

***

### Isolation of the selected GPU

_Remark : the first GPU in the IOMMU Groups is not necessarely the first on the motherboard._

In the vfio-pci-override-vga.sh file, add one line for each sub-component of the GPU (4 for the NVidia RTX for example). Example bellow :

```
echo "vfio-pci" > /sys/bus/pci/devices/0000:02:00.0/driver_override
echo "vfio-pci" > /sys/bus/pci/devices/0000:02:00.1/driver_override
echo "vfio-pci" > /sys/bus/pci/devices/0000:02:00.2/driver_override
echo "vfio-pci" > /sys/bus/pci/devices/0000:02:00.3/driver_override
```

Then, 
- place file vfio.conf in /etc/modprobe.d/
 Add the following:
```
    ##merged blacklists. current config chooses nvidia drivers.
    ##rmmod and modprobe -i do not work here. move kernel module commands to the installed .sh file

    blacklist nouveau
    blacklist lbm-nouveau
    options nouveau modeset=0
    alias nouveau off
    alias lbm_nouveau off

    #softdep nouveau pre: vfio-pci
    #softdep nvidia pre: nouveau ##check if this line or softdeps are required at all.

    install vfio-pci /sbin/vfio-pci-override-vga.sh
    options vfio-pci ids=0000:02:00.0,0000:02:00.1,0000:02:00.2,0000:02:00.3
```

- place file vfio-pci-override-vga.sh in /sbin/
- make the .sh file executable "chmod u+x /sbin/vfio-pci-override-vga.sh"

Create separately the file /etc/modprobe.d/nvidia.conf which contains :

```
softdep nvidia_430 pre: vfio-pci (might be the only useful line)
softdep nouveau pre: vfio-pci
softdep nvidia pre: vfio-pci
softdep nvidia-* pre: vfio-pci
softdep nvidia_* pre: vfio-pci
```

Run `sudo update-initramfs -u` to update your boot image. Reboot.

In case of success, only one of your GPUs will be capable of showing you the login screen, the one that you have not overridden. Else, both screens display information as before.

run `lspci -nk` to confirm the isolation. You might get an output as this one:

```
0a:00.0 0300: 10de:1e04 (rev a1)
	Subsystem: 1462:3711
	Kernel driver in use: vfio-pci
	Kernel modules: nvidiafb, nouveau, nvidia_drm, nvidia
0a:00.1 0403: 10de:10f7 (rev a1)
	Subsystem: 1462:3711
	Kernel driver in use: vfio-pci
	Kernel modules: snd_hda_intel
0a:00.2 0c03: 10de:1ad6 (rev a1)
	Subsystem: 1462:3711
	Kernel driver in use: vfio-pci
0a:00.3 0c80: 10de:1ad7 (rev a1)
	Subsystem: 1462:3711
	Kernel driver in use: vfio-pci
```

If the isolation is successful, the Kernel driver in use for the isolated GPU is vfio-pci. A failure will show the NVIDIA/nouveau module in use which will mean that you have to debug what went wrong.

***

## Virtual Machine

### Prerequisites

Before starting, install the virtualization manager and related software via: `sudo apt-get install qemu-kvm libvirt-bin libvirt-daemon-system bridge-utils virt-manager ovmf hugepages`

Download the stable VirtIO: https://docs.fedoraproject.org/en-US/quick-docs/creating-windows-virtual-machines-using-virtio-drivers/index.html

This ISO file will be used later on during the setup.

***

### Setup of the VM

Open Virt Manager.

We'll first do a VM that will be temporary.

Select first to setup the VM with an iso file. Search for the Windows iso (that can be downloaded from the Box).

Then, select 2 cores and 4096 GB of RAM. Assign 100GB at least (150 would be better).
Select **Customize before installation** in the last window.

_Remark: Leave all network settings as is (no need to setup a bridge network in our case)._

In the parameters of the VM, change the following settings:
- Overview : Bios (seems to work better for RTX GPU, UEFI is adviced for all other type of Nvidia GPU) ; leave the chipset as is
- CPU : Core2duo
- Disk 1 -> Advanced options -> Disk bus : VirtIO
- IDE CDROM 1 : select the Windows iso
- Add Hardware -> Storage -> Select or create custom storage -> VitIO driver -> Device Type : CDROM
- Boot Options : Select VirtIO Disk 1, IDE CDROM 1 & 2 and put them in the following order : CDROM 1 > VirtIO Disk 1 > CDROM 2
- Add Hardware -> PCI Host Device -> Add the GPU ids (all of them)

***

### Windows installation

When selecting the storage on which to install Windows, select install drivers -> Browse and select the right storage driver (usually `viostor/`). Then follow the steps until windows boots on desktop screen.

Once you've booted in Windows, go to device manager and install the missing drivers from the VirtIO CDROM.

If you get error code 43 for your GPU, don't panic and shutdown Windows. This error can occur when the NVidia driver in the windows VM detects that it is running in a virtual environment.

Then execute the following command: `virsh dumpxml VMtodumpfrom > NewXMLfile`. This will copy the config file of the VM you just set up.

Modify this new xml file to have the first lines like this :

```
<domain type='kvm' xmlns:qemu='http://libvirt.org/schemas/domain/qemu/1.0'>
  <name>NAME_OF_THE_NEW_VM</name>
  <title>NAME_OF_THE_NEW_VM</title>
```

Remove the line defining the `uuid` of the VM (this line is normally located just under the `name` line).

Then copy the following lines between `</vcpu>` and `<os>` :

```
<qemu:commandline>
<qemu:arg value='-cpu'/> 
<qemu:arg value='host,kvm=off,hv_relaxed,hv_spinlocks=0x1fff,hv_vapic,hv_time,hv_vendor_id=whatever'/>
</qemu:commandline>
```

To have better performance, we'll use hugepages. This feature is enabled by adding the following lines just after the previous qemu:commandline ones:

```
<memoryBacking>
  <hugepages/>
</memoryBacking>
```

Important : if you see a path between `<nvram>` and `</nvram>` then something went wrong during the installation (Make sure you choose BIOS instead of UEFI as a firmware setting in overview)

Execute : `virsh define NewXMLfile` (We define a new VM from the file we just modified). To ensure that the changes are taken into account, close VirtManager and run `sudo systemctl restart libvirtd`.

Reboot VirtManager and launch your VM. It should boot on the secondary screen. Make sure Windows detect and use the assign GPU (the one you isolated). If it´s the case then you are done with the One Computer Setup!! Well played !! 🥇
 
***


### In case of blue screen of death at boot...

If you have a **blue screen** at startup of the VM, exectute the following command lines :

`echo 1 > /sys/module/kvm/parameters/ignore_msrs` (root access required)

Then create a .conf file in `/etc/modprobe.d/` (for example `kvm.conf`) that includes the line : `options kvm ignore_msrs=1`

Set the CPU configuration to "host-passthrough" (enter it by hand as it doesn't exist in the list) in virt Manager.

Also in virt-manager, make sure that the display is configured as "Display VNC" (type: VNC server and Adress: Localhost only).

Once it has booted on the secondary screen, shutdown the VM and assign half the RAM to the VM. For the CPU, check Copy host CPU configuration and manually set CPU topology.
In my case, with a 32 threads CPU, I gave 1 socket 8 cores and 2 threads. For each the RAM and and the CPU, in the current allocation, set the maximal allocation (16 cores and 32GB RAM in my case).
In windows, make sure it uses the hardware you gave to the VM.

🎊 _**Congratulations, the setup is finished**_ 🎊


## References

http://mathiashueber.com/amd-ryzen-based-passthrough-setup-between-xubuntu-16-04-and-windows-10/ (maybe the most useful if the setup is done with a Ryzen CPU)

http://mathiashueber.com/ryzen-based-virtual-machine-passthrough-setup-ubuntu-18-04/

https://wiki.archlinux.org/index.php/PCI_passthrough_via_OVMF

https://bufferoverflow.io/gpu-passthrough/

https://blog.zerosector.io/2018/07/28/kvm-qemu-windows-10-gpu-passthrough/

https://heiko-sieger.info/running-windows-10-on-linux-using-kvm-with-vga-passthrough/#The_Need