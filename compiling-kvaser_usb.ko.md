Download Kvaser SocketCAN Device Drivers from https://www.kvaser.com/product/kvaser-hybrid-2xcan-lin/

In general, follow the README but in addition tell make to use proper compiler and linker. The final command should look like:

```
make CC=/home/konst/nvidia_clean/nvidia_sdk/DRIVE_OS_5.0.10.3_SDK_with_DriveWorks_Linux_OS_PX2_AUTOCHAUFFEUR/DriveSDK/toolchains/tegra-4.9-nv/usr/libexec/aarch64-gnu-linux/gcc/aarch64-gnu-linux/4.9.4/gcc LD=/home/konst/nvidia_clean/nvidia_sdk/DRIVE_OS_5.0.10.3_SDK_with_DriveWorks_Linux_OS_PX2_AUTOCHAUFFEUR/DriveSDK/toolchains/tegra-4.9-nv/usr/libexec/aarch64-gnu-linux/gcc/aarch64-gnu-linux/4.9.4/ld
```