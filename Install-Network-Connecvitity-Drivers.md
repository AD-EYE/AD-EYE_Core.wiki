Install Network Connectivity Drivers
------------------------------------

|  Name of the driver | Link to download the driver |
|---|---|
| libelf-dev | [Download from OneDrive](https://kth-my.sharepoint.com/:u:/g/personal/naveenm_ug_kth_se/EYfrVM2gN3ZDkeC0zV5w43oBnJsTqgSwrHN5U50GtW1XzQ?e=mdIWeR) |
| 2.5G Ethernet LINUX driver r8125 (Source) | [Download from OneDrive](https://kth-my.sharepoint.com/:u:/g/personal/naveenm_ug_kth_se/ERGebzG1IJ1Hn0g6EaQ96ccBOeAVDzfm3kGeGi_XV_7eQg?e=HPzNtu) | 
| Ethernet, Killer E3000 realtek-r8125 (Compiled)  |  [Download from web](https://github.com/awesometic/realtek-r8125-dkms/releases/tag/9.004.01-1) or [Download from OneDrive](https://kth-my.sharepoint.com/:u:/g/personal/naveenm_ug_kth_se/EZu-frLJvbRKv14C1ORzqeEBQttuJGv5_fAOhLol8xLeuw?e=M6LMJI)| 
| dkms_2.2.0.3-2  |  [Download from OneDrive](https://kth-my.sharepoint.com/:u:/g/personal/naveenm_ug_kth_se/EYPmt-wln9NKjKoqqcZIubEBnW7IWKrmptURnyFXX5L5pA?e=WiRnEf) | 
| Installing dkms drivers without internet|  Follow instructions below | 
| A6100 wifi adapter | [git](https://github.com/abperiasamy/rtl8812AU_8821AU_linux.git) |

Run the following commands by navigating to the respective folders where we have installed them

1. `sudo dpkg -i dkms_***-***_all.deb`

2. `sudo dpkg -i libelf-dev_***-***_amd64.deb` (might have a dependency error, if so, just carry on)`

3. `sudo sh autorun.sh` (Source Version before running this command extract the contents and then from the folder created run the file autorun.sh)

   (The alternative is using the compiled version: `sudo dpkg -i realtek-r8125-***_amd64.deb`. Note that it might not work with the acs patch)

5. Reboot the system.

After installing the network drivers we need to install the graphics drivers.