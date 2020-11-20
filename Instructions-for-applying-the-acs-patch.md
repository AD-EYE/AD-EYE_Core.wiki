
Download the kernel patch Image and Headers from here: https://queuecumber.gitlab.io/linux-acs-override/ 

After installing the acs patch we need to reboot the system and select the installed acs patch in GRUB.

## Install the network connectivity drivers and GPU drivers.

|  Name of the driver | Link to download the driver  |
|---|---|---|
| 2.5G Ethernet LINUX driver r8125  | [Download from here](https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-


|  Name of the driver | Link to download the driver |
|---|---|
| 2.5G Ethernet LINUX driver r8125 | [Download Here](https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-gigabit-ethernet-pci-express-software) | 
| Ethernet, Killer E3000 realtek-r8125  |  [Download Here](https://github.com/awesometic/realtek-r8125-dkms/releases/tag/9.004.01-1) | 
|   | Windows (virtual machine)  | windows remote desktop IP: 130.237.59.134 |
| adeye06  | Ubuntu  | Teamviewer ID: 1582648652 |
|   | Windows (virtual machine)  | Teamviewer ID: 1798595751 |
Download the drivers from the following links:

From the following link download 2.5G Ethernet LINUX driver r8125 for kernel up to 5.6 
https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-gigabit-ethernet-pci-express-software

**Ethernet, Killer E3000 realtek-r8125**:
 https://github.com/awesometic/realtek-r8125-dkms/releases/tag/9.004.01-1

After downloading the drivers navigate to the folder where we have drivers 

Run the commands

(for eg:/home/adeye/Downloads/r8125-9.004.01)

`sudo sh autorun.sh`

(for eg:/home/adeye/Downloads)

`sudo dpkg -i dkms_2.2.0.3-2ubuntu11_all.deb`

`sudo dpkg -i realtek-r8125-dkms_9.004.01-1_amd64.deb`

Reboot the system.

**We can download the drivers without the internet access using the following link** 

-**Wifi, Killer AX1650** 
https://support.killernetworking.com/knowledge-base/killer-ax1650-in-debian-ubuntu-16-04-without-internet-access/

After installing the network drivers we need to install the graphics drivers.

Install NVIDIA GPU Driver
-------------------------
(You can download the latest NVIDIA GPU driver (.run file) from <http://www.nvidia.com/Download/index.aspx>)

1. If graphical login-screen appears, press `[Alt] + [Ctrl] + [F1]` and login by virtual console (CUI environment).

2. Execute `$sudo service lightdm stop` to kill X server temporarily.

3. Remove all nvidia packages: `$sudo apt-get remove --purge nvidia*`.

4. Execute `$sudo sh NVIDIA-*.run`  or `$sudo sh NVIDIA-*.run --no-opengl-files` (on laptops that have both integrated graphic card and NVIDIA-GPU).

    _NOTE:_
    **DO NOT run the NVIDIA configuration for X windowing system at the end of the installation of the GPU driver on laptop**,
    since your integrated graphic card will be used to display the desktop.
    The NVIDIA card will run whenever needed automatically.

5. Reboot system


On adeye08 used NVIDIA-Linux-x86_64-430.50.run

On adeye07 used NVIDIA-Linux-x86_64-450.80.02.run

Used the acs patch 4.15.5-acso on adeye08 

Used the acs patch 5.7.5-acso on adeye07 



Tutorial: https://www.youtube.com/watch?v=JBEzshbGPhQ (guide for ACS Kernel patch)