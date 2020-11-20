
Download the kernel patch from here: https://queuecumber.gitlab.io/linux-acs-override/ 

After installing the acs patch we need to reboot the system. 

While rebooting the system select the installed acs patch.

Used the acs patch 4.15.5-acso on adeye08 with NVIDIA-Linux-x86_64-430.50.run

Used the acs patch 5.7.5-acso on adeye07 with NVIDIA-Linux-x86_64-450.80.02.run

We need to install the drivers for network connectivity.

Download the drivers from the following link:

**Ethernet, Killer E3000** realtek-r8125:
 https://github.com/awesometic/realtek-r8125-dkms/releases/tag/9.004.01-1

After downloading the drivers navigate to the folder where we have drivers 

Run the command `sudo dpkg -i dkms_2.2.0.3-2ubuntu11_all.deb`

`sudo dpkg -i realtek-r8125-dkms_9.004.01-1_amd64.deb`

**We can download the drivers without the internet access using the following link** 

-**Wifi, Killer AX1650** 
https://support.killernetworking.com/knowledge-base/killer-ax1650-in-debian-ubuntu-16-04-without-internet-access/


Tutorial: https://www.youtube.com/watch?v=JBEzshbGPhQ (guide for ACS Kernel patch)