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

## ssdCaffe
Follow the steps here: [Install SSDCAFE](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-CUDA-and-ssdCaffe#install-ssdcafe)
### Note
1. Besides [Modifications](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-CUDA-and-ssdCaffe#modifications) recommended here; add `sm=61` and `sm=62` to Makefile.config may also needed for PX2 board.
2. During the compilation process, `make runtest` will report several broken tests, but this won't cause a real error on PX2.

Source: https://devtalk.nvidia.com/default/topic/1066619/errors-when-build-the-single-shot-detector-ssd-on-px2/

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
