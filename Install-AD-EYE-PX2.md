# Current versions
* Embedded plateform: PX2 AutoChauffeur(P2379)
* Ubuntu: 16.04
* ROS: Kinetic
* OpenCV: 2.4.9.1
* CUDA: 9.2

# Installation
For NVIDIA is continuously updating the software support for Drive PX2, methods on this page are only guaranteed to be valid before November 27, 2019. Please follow up on any updates from NVIDIA after this date; get official support in the [NVIDIA developer forum for Drive PX2](https://devtalk.nvidia.com/default/board/182/drive-px2/).

## Driver and CUDA
 is provided to flash the board

0.9.14.4964

We tried to delete the old version CUDA and install the latest version following the instructions we found on the Internet, but it didn't work. Then we realized the information is for PC. Regard to NVIDIA Drive PX 2, we should use SDK Manager(https://developer.nvidia.com/nvidia-sdk-manager) to flash PX2 board. After flashing, the board will install Driver and CUDA we need automatically.
## ROS Kinetic
We followed the instruction(https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-ROS-Kinetic) to install ROS successfully.
## ssdCaffe
we followed the instruction(https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-CUDA-and-ssdCaffe) to install ssdCaffe successfully.
## Autoware and AD EYE

# Precautions for embedded system
## Disk space
The disk space of PX2 is not large, maybe you need a mobile disk when you install some applications which occupy large space.
## Memory (RAM)
When we installed the Autoware and ran a demo on Autoware, we met some error messages replied the RAM was not enough. We should close the browser and other applications to free RAM. Furthermore, we can use swap space the get more memory.
# Known bugs and possible workarounds
## 1.Missing package while installing Autoware
Error: `cmake error at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:83    Could not find a package configuration file provided by "autoware_build_flags"
`

Solution: `sudo apt-get update`,`sudo apt-get install -y` + your missing package name
## 2.can not locate the vision-ssd-detect

Solution: the address of vision-ssd-detect is under the adeye folder, we should move it under the nvidia folder.
