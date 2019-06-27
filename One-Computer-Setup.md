# One Computer Setup

This guide provides the steps to establish a One Computer Setup, which consists of doing a GPU passthrough (or PCI passthrough) and setup a Virtual Machine that will run on the isolated GPU. 

Essentially, with the PCI passthrough, one of the GPUs is isolated from the NVIDIA driver and a dummy driver is loaded there instead. 

For its part, the VM allows to have 2 OS running on the same computer at the same moment, with great graphic performance (it is not always the case with standard virtual machines without GPU passthrough).

_**WARNING : Before attempting anything further, we highly recommand to read this guide in its entirety and the links in the references section.**_

## GPU Isolation

Before doing anything, update BIOS to latest available version.

Then, in BIOS :
- Disable all raid configuration
- Turn on VT-d / IOMMU options

### NVidia settings

***

First of all, attach one monitor to a GPU, and another monitor to the **other** GPU.
Then go to the NVidia settings by typing `sudo gksu nvidia-settings` (the "sudo" is important as we'll change the configuration of the X-server). 

Go to the X server Display configuration. Enable the screen connected to the second GPU. Activate the Xinerama setting.

Before continuing, Ubuntu should show the display on both monitors.

### Enabling IOMMU

***

First, enable IOMMU by modifying the GRUB config: `sudo nano /etc/default/grub`

and edit it to match: 
- `GRUB_CMDLINE_LINUX_DEFAULT="amd_iommu=on iommu=pt kvm_amd.npt=1"` if you run on an AMD CPU
- `GRUB_CMDLINE_LINUX_DEFAULT="quiet splash intel_iommu=on vfio_iommu_type1.allow_unsafe_interrupts=1 pcie_acs_override=downstream` if you run on an Intel CPU

afterwards use: `sudo update-grub` and reboot your system.

Afterwards one can verify if iommu is enabled: `dmesg |grep AMD-Vi`

### Identification of the guest GPU

***

To list all the IOMMU Groups and devices, run the following command:

`for d in /sys/kernel/iommu_groups/*/devices/*; do n=${d#*/iommu_groups/*}; n=${n%%/*}; printf 'IOMMU Group %s ' "$n"; lspci -nns "${d##*/}"; done; | grep nvidia`

You should get an output of this type:

_**INSERT OUTPUT FROM UBUNTU**_

**I would recommand to store this output into a text file, so you won't have to run this command multiple times.**

_**Every device group must be passed through together. A passthrough of only one of the devices will not work.**_
Each GPU typically also has an audio device associated with it that must also "passed through". In the last NVidia GPUs, like the RTX2000 series, you will also see a USB bus manager. That is due to the USB-c port on the GPU.

### Isolation of the selected GPU

_Remark : the first GPU in the IOMMU Groups is not necessarely the first on the motherboard._

In the vfio-pci-override-vga.sh file, add one line for each subcomponent of the GPU (4 for the NVidia RTX for example). Example bellow :

```
echo "vfio-pci" > /sys/bus/pci/devices/0000:02:00.0/driver_override
echo "vfio-pci" > /sys/bus/pci/devices/0000:02:00.1/driver_override
echo "vfio-pci" > /sys/bus/pci/devices/0000:02:00.2/driver_override
echo "vfio-pci" > /sys/bus/pci/devices/0000:02:00.3/driver_override
```

Then, 
- place file vfio.conf in /etc/modprobe.d/
- place file vfio-pci-override-vga.sh in /sbin/
- make the .sh file executable "chmod u+x /sbin/vfio-pci-override-vga.sh"

Create separately the file /etc/modprobe.d/nvidia.conf which contains :

```
softdep nvidia_430 pre: vfio-pci (sans doute la seule ligne utile)
softdep nouveau pre: vfio-pci
softdep nvidia pre: vfio-pci
softdep nvidia-* pre: vfio-pci
softdep nvidia_* pre: vfio-pci
```

Run `sudo update-initramfs -u` to update your boot image. Reboot

In case of success, only one of your GPUs will be capable of showing you the login screen, the one that you have not overridden. Else, both screens display information as before.

run `lspci -nk` to confirm

```
02:00.0 0300: 10de:1b06 (rev a1)
   Subsystem: 1028:3600
   Kernel driver in use: vfio-pci
   Kernel modules: nvidiafb, nouveau, nvidia_drm, nvidia
02:00.1 0403: 10de:10ef (rev a1)
   Subsystem: 1028:3600
   Kernel driver in use: vfio-pci
   Kernel modules: snd_hda_intel
```

If the isolation is successful, the Kernel driver in use for the isolated GPU is vfio-pci. A failure will show the NVIDIA/nouveau module in use which will mean that you have to debug what went wrong.





	---------------------------------------------------------------------
	Next step:

	Install "virt-manager and related packages"
		run "sudo apt install qemu-kvm libvirt-clients libvirt-daemon-system bridge-utils virt-manager ovmf hugepages"

	Download redhat driver ISO : https://launchpad.net/kvm-guest-drivers-windows/+download

	Create a new VM

	Add the ISO for the windows disk as the install media
	Create a disk of at least a 100 GB.

	Select "configure before final install"  in the options
	Select in the tab "overview firmware UEFI : This step is important.

	Change processor configuration to core2duo with 2 cores and 2 gb of ram: This may not be necessary in every case, but was needed in mine

	Add a CD drive and connect the redhat driver ISO to it

	Click on "begin installation"
	Follow instructions to install windows
	Go to device manager in windows, install drivers from the Redhat ISO CD

	Once installation is done, all drivers are installed, edit the VM you created and change the CPUs tab such that you have half the CPU cores available allocated to windows.
	Check the "copy host configuration tab"
		info: windows has socket limitations: not more than 2 sockets are allowd for home/education edition

		In my case, I allocated 6 of 12 available cores to the windows machine.
			example below
			"	Logical host cpu: 12
				current allocation : 6
				manually set top
				2 Sockets
				4 Cores
				1 Threads
			"
	Allocate half the RAM avaialable to the VM

	--------------------------
	Errors and Performance

	//this part involves modifying the VM. I do not exactly recollect what tools I used other than virsh, dumpxml. but google is your friend.

	Nvidia error 43 error can occur when the nvidia driver in the windows VM detects that it is running in a virtual environment.
	This causes the display connected to the "passed through GPU" to not be used.

	Google for the solution which involves editing the xml file that defines your machine.
	See example file: VM_Windows_XML_fixed_43

	Huge pages are needed for increasing performance.
	See example file:	"VM_Windows_XML_fixed_43_hugep.xml"

	tips:
		dumpxml is a nice way to clone the VM.
		"sudo systemctl restart libvirtd" after changes to the xml

References:

http://mathiashueber.com/amd-ryzen-based-passthrough-setup-between-xubuntu-16-04-and-windows-10/ (maybe the most useful if the setup is done with a Ryzen CPU)

http://mathiashueber.com/ryzen-based-virtual-machine-passthrough-setup-ubuntu-18-04/

https://wiki.archlinux.org/index.php/PCI_passthrough_via_OVMF

https://bufferoverflow.io/gpu-passthrough/

https://blog.zerosector.io/2018/07/28/kvm-qemu-windows-10-gpu-passthrough/

https://heiko-sieger.info/running-windows-10-on-linux-using-kvm-with-vga-passthrough/#The_Need