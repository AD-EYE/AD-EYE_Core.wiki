# Current versions
* Embedded plateform: PX2 AutoChauffeur(P2379)
* Ubuntu: 16.04
* ROS: Kinetic
* OpenCV: 2.4.9.1
* CUDA: 9.2

# Installation
For NVIDIA is continuously updating the software support for Drive PX2, methods on this page are only guaranteed to be valid before November 27, 2019. Please follow up on any updates from NVIDIA after this date; get official support in the [NVIDIA developer forum](https://devtalk.nvidia.com/default/board/182/drive-px2/) for Drive PX2.

## Driver and CUDA
 [NVIDIA SDK Manager](https://developer.nvidia.com/nvidia-sdk-manager) is provided to flash the board. The needed GPU driver, CUDA and cuDNN are included. The highest version is SDK Manager 0.9.14.4964 with CUDA 9.2 for now. To know GPU information, run sample `/usr/local/cuda/samples/1_Utilities/deviceQuery`.

Source: https://devtalk.nvidia.com/default/topic/1066116/gpu-driver-of-px2-autochauffeur-p2379-/ 

If the lower version of CUDA is needed, choose past versions of SDK to flash the board.

Source: https://devtalk.nvidia.com/default/topic/1066757/zed-camera-working-on-drive-px-2/

## ROS Kinetic
[Install ROS Kinetic](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-ROS-Kinetic)

If broken ROS dependencies show up when installing ROS or when running the simulation they can be fixed by executing:
```
sudo apt install ros-kinetic-'name of package'
```
In our case we had a rviz package missing which got fixed by executing:
```
sudo apt install ros-kinetic-jsk-rviz-plugins
```

## ssdCaffe
Follow the steps here: [Install SSDCAFE](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-CUDA-and-ssdCaffe#install-ssdcafe)
### Fix error: Permission denied: "/home/adeye/ssdcaffe/results/SSD_512X512"   [vision_ssd_detect-19] process has died
Solution: the path to vision-ssd-detect is incorrect, it should be changed to the correct path. The path is set by the file deploy.prototxt which should be found in a path similar to what we found: `/home/nvidia/AD-EYE_Core/AD-EYE/Data/ssdcaffe_models/AD-EYE_SSD_Model/SSD_512x512`. The folder path code in deploy.prototxt can be found at lines 1821, 1824 and 1825. If you cannot find the file or line simply use the linux grep command, e.g. `grep -Hrn 'search term' path/to/files` where path/to/files can be omitted if you're already in the correct folder.

### Fix "[vision_ssd_detect-18] process has died..."
If the methods given [here](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-CUDA-and-ssdCaffe#fix-vision_ssd_detect-18-process-has-died) doesn't work, another method can be tried: create a file `caffe.conf` in the folder `/etc/ld.so.conf.d`; add the path of `libcaffe.so.1.0.0-rc3` into the file `caffe.conf`; run `sudo ldconfig`.

### Note
1. Besides [Modifications](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-CUDA-and-ssdCaffe#modifications) recommended here; add `sm=61` and `sm=62` to Makefile.config may also needed for PX2 board. (One of the methods dealing with error "[vision_ssd_detect-18] process has died...")
2. During the compilation process, `make runtest` will report several broken tests, but this won't cause a real error on PX2.

Source: https://devtalk.nvidia.com/default/topic/1066619/errors-when-build-the-single-shot-detector-ssd-on-px2/

## Autoware and AD-EYE
[Install Autoware and AD EYE](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-Autoware-and-AD-EYE#install-autoware)
### Fix error: Missing package while installing Autoware
Error message: `cmake error at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:83  Could not find a package configuration file provided by "autoware_build_flags"`

Solution: `sudo apt-get update`, `sudo apt-get install -y` + your missing package name
### 

# Testing
If the connection/communication between the prescan computer (host) and the PX2 is not working but no error messages are displayed on the host computer, it is most likely due to the argument of the command used to setup the connection. The command used is `rosinit('IP_OF_COMPUTER')` where IP_OF_COMPUTER can either be the network address or the set name associated with the IP. Due to a Prescan bug the command should always use the name which is, unless changed, "tegra-ubuntu". To associate the IP with a name add the IP address and name to the file `C:\Windows\System32\drivers\etc\hosts`.









# Precautions for embedded system
## Disk space
The limited disk space of PX2 may cause errors during installation steps, so always keep an eye on the remaining space and clean up useless files. Maybe useful tips: 
1. Download stuff on a mobile hard drive; but care about the dependencies if installed software on a mobile hard drive.
2. Use `rosclean purge` to clean up the ros log files. Source: http://wiki.ros.org/rosclean
### Fix "Package exfat-utils is..." (Hard drive cannot be recognized)
```
sudo add-apt-repository "deb http://archive.ubuntu.com/ubuntu $(lsb_release -sc) universe"
sudo add-apt-repository universe
sudo apt-get update
sudo apt-get install exfat-fuse exfat-utils 
```
Source: https://unix.stackexchange.com/questions/321494/ubuntu-16-04-package-exfat-utils-is-not-available-but-is-referred-to-by-anothe


## Memory (RAM)
Ubuntu 16.04 on PX2 has less than 6 Gb RAM space, while Autoware installation may need more space. This process will always get stuck and finally terminated with errors, besides keeping applications with large RAM space occupied closing (e.g. browser)，swap space may be needed. There is a trade-off between disk space and ram space, in our cases, we allocate 2G space for swapfile. [Guide to Creating Swap Space](https://devanswers.co/guide-creating-swap-space-ubuntu-16-04/)

