
To Download the kernel patch Image and Headers [Click here](https://queuecumber.gitlab.io/linux-acs-override/)

Run the following commands by navigating to the respective folders where we have installed them

`sudo dpkg -i linux-headers-***-acso_***_amd64.deb`

`sudo dpkg -i linux-image-***-acso_***_amd64.deb`

After installing the acs patch we need to reboot the system and select the installed acs patch in GRUB.

Install Network Connectivity Drivers
------------------------------------

|  Name of the driver | Link to download the driver |
|---|---|
| 2.5G Ethernet LINUX driver r8125 | [Download Here](https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-gigabit-ethernet-pci-express-software) | 
| Ethernet, Killer E3000 realtek-r8125  |  [Download Here](https://github.com/awesometic/realtek-r8125-dkms/releases/tag/9.004.01-1) | 
| dkms_2.2.0.3-2  |  [Download Here]() | 

Run the following commands by navigating to the respective folders where we have installed them

1. `sudo sh autorun.sh`

2. `sudo dpkg -i dkms_***-***_all.deb`

3. `sudo dpkg -i realtek-r8125-***_amd64.deb`

4. Reboot the system.

[click here to Download the Wifi, Killer AX1650 drivers without internet access]( https://support.killernetworking.com/knowledge-base/killer-ax1650-in-debian-ubuntu-16-04-without-internet-access/)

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

5. Reboot system.

Computer Specifications
-------------------------

|  Computer name | ACS patch  | GPU Driver |
|---|---|---|
| adeye07u | 5.7.5-acso | NVIDIA-Linux-x86_64-450.80.02.run |
| adeye08u | 4.15.5-acso | NVIDIA-Linux-x86_64-430.50.run |



Tutorial: https://www.youtube.com/watch?v=JBEzshbGPhQ (guide for ACS Kernel patch)

Download the drivers from the following links:

From the following link download 2.5G Ethernet LINUX driver r8125 for kernel up to 5.6 
https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-gigabit-ethernet-pci-express-software

**Ethernet, Killer E3000 realtek-r8125**:
 https://github.com/awesometic/realtek-r8125-dkms/releases/tag/9.004.01-1

-**Wifi, Killer AX1650** 
https://support.killernetworking.com/knowledge-base/killer-ax1650-in-debian-ubuntu-16-04-without-internet-access/

On adeye08 used NVIDIA-Linux-x86_64-430.50.run

On adeye07 used NVIDIA-Linux-x86_64-450.80.02.run

Used the acs patch 4.15.5-acso on adeye08 

Used the acs patch 5.7.5-acso on adeye07 



