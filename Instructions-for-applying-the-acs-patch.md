
To Download the kernel patch Image and Headers [Click here](https://queuecumber.gitlab.io/linux-acs-override/)

Run the following commands by navigating to the respective folders where we have installed them

`sudo dpkg -i linux-headers-***-acso_***_amd64.deb`

`sudo dpkg -i linux-image-***-acso_***_amd64.deb`

After installing the acs patch we need to reboot the system and select the installed acs patch in GRUB.

Install Network Connectivity Drivers
------------------------------------

|  Name of the driver | Link to download the driver |
|---|---|
| libelf-dev | [Download from box](https://kth.app.box.com/file/744729680334) |
| 2.5G Ethernet LINUX driver r8125 (Source) | [Download from web](https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-gigabit-ethernet-pci-express-software) or [Download from box](https://kth.app.box.com/file/744717276830) | 
| Ethernet, Killer E3000 realtek-r8125 (Compiled)  |  [Download from web](https://github.com/awesometic/realtek-r8125-dkms/releases/tag/9.004.01-1) or [Download from box](https://kth.app.box.com/file/744734148672)| 
| dkms_2.2.0.3-2  |  [Download from box](https://kth.app.box.com/file/744717077500) | 
| Installing dkms drivers without internet|  [Instructions Here](https://support.killernetworking.com/knowledge-base/killer-ax1650-in-debian-ubuntu-16-04-without-internet-access/) | 

Run the following commands by navigating to the respective folders where we have installed them

1. `sudo dpkg -i dkms_***-***_all.deb`

2. `sudo dpkg -i libelf-dev_***-***_amd64.deb` (might have a dependency error, if so, just carry on)`

3. `sudo sh autorun.sh` (Source Version before running this command extract the contents and then from the folder created run the file autorun.sh)

4. `sudo dpkg -i realtek-r8125-***_amd64.deb` (Compiled Version)

5. Reboot the system.

[Instructions to Download the drivers without internet access]( https://support.killernetworking.com/knowledge-base/killer-ax1650-in-debian-ubuntu-16-04-without-internet-access/)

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



