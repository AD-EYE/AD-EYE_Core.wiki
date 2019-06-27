# One Computer Setup

This guide provides the steps to establish a One Computer Setup, which consists of doing a GPU passthrough (or PCI passthrough) and setup a Virtual Machine that will run on the isolated GPU. 

Essentially, with the PCI passthrough, one of the GPUs is isolated from the NVIDIA driver and a dummy driver is loaded there instead. 

For its part, the VM allows to have 2 OS running on the same computer at the same moment, with great graphic performance (it is not always the case with standard virtual machines without GPU passthrough).

_**WARNING : Before attempting anything further, we highly recommand to read this guide in its entirety and the links in the references section.**_

## GPU Isolation


### NVidia settings

First of all, attach one monitor to a GPU, and another monitor to the **other** GPU.
Then go to the NVidia settings by typing `sudo gksu nvidia-settings` (the "sudo" is important as we'll change the configuration of the X-server). 
Go to the X server Display configuration. Enable the screen connected to the second GPU. Activate the Xinerama setting.

Before continuing, Ubuntu should show the display on both monitors.

### IOMMU Groups

First, ensure IOMMU is enabled i.e. bios settings are right :
run "dmesg | grep AMD-Vi"
		This command should show information about IOMMU being enabled.

	Run file "iommu_grouping_check" in terminal, check file.txt on your desktop to ensure that the two nvidia cards are in different groups

	Sample from my file.txt below.
		"
		IOMMU Group 16 01:00.0 VGA compatible controller [0300]: NVIDIA Corporation Device [10de:1b06] (rev a1)
		IOMMU Group 17 02:00.0 VGA compatible controller [0300]: NVIDIA Corporation Device [10de:1b06] (rev a1)
 		"
	Every device group must be passed through together. A passthrough of only one of the devices will not work.
	Each GPU typically also has an audio device associated with it that must also "passed through".

		02.00.0,1 are my device IDs, note the IDs for yours.

	Modify file vfio-pci-override-vga.sh to add ONE of your groups in the place of mine.

	Place file vfio.conf                   in     /etc/modprobe.d/
	Place file vfio-pci-override-vga.sh    in     /sbin/
	Make the .sh file executable "chmod u+x /sbin/vfio-pci-override-vga.sh"


	replace the "GRUB_CMDLINE_LINUX_DEFAULT" line in file "/etc/default/grub" with ONE the following
	Intel CPU:
		"GRUB_CMDLINE_LINUX_DEFAULT="quiet splash intel_iommu=on vfio_iommu_type1.allow_unsafe_interrupts=1 pcie_acs_override=downstream""
	AMD CPU: (untested, since I use intel)
		"GRUB_CMDLINE_LINUX_DEFAULT="amd_iommu=on iommu=pt kvm_amd.npt=1""

	run "sudo update-grub"

	run "sudo update-initramfs -u"



	Reboot.

		Success
			On reboot, only one of your GPUs will be capable of showing you the login screen, the one that you have not overridden
		Failure?
			Both screens display information as before.

	Run "lspci -nk" to confirm
		Sample output from my system (success) showing that kernel driver in use is "vfio-pci"
		"
			02:00.0 0300: 10de:1b06 (rev a1)
				Subsystem: 1028:3600
				Kernel driver in use: vfio-pci
				Kernel modules: nvidiafb, nouveau, nvidia_drm, nvidia
			02:00.1 0403: 10de:10ef (rev a1)
				Subsystem: 1028:3600
				Kernel driver in use: vfio-pci
				Kernel modules: snd_hda_intel
		"
		A failure will show the NVIDIA/nouveau module in use which will mean that you have to debug what went wrong.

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
	https://wiki.archlinux.org/index.php/PCI_passthrough_via_OVMF
	https://bufferoverflow.io/gpu-passthrough/
	https://blog.zerosector.io/2018/07/28/kvm-qemu-windows-10-gpu-passthrough/
	http://mathiashueber.com/amd-ryzen-based-passthrough-setup-between-xubuntu-16-04-and-windows-10/
	http://mathiashueber.com/ryzen-based-virtual-machine-passthrough-setup-ubuntu-18-04/
	https://heiko-sieger.info/running-windows-10-on-linux-using-kvm-with-vga-passthrough/#The_Need