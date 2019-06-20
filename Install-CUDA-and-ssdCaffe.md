Installation of NVIDIA Driver and CUDA
========================================


Disable Nouveau (default graphic driver on Ubuntu)
--------------------------------------------------
1. Open `/etc/modprobe.d/blacklist-nouveau.conf` and add the following lines:
   ```bash
   blacklist nouveau
   options nouveau modeset=0
   ```
   Save it (`sudo` privilege may be required).

2. Execute `$sudo update-initramfs -u` and reboot system.


Install NVIDIA GPU Driver
-------------------------
(You can download the latest NVIDIA GPU driver (.run file) from <http://www.nvidia.com/Download/index.aspx>)

1. If graphical login-screen appears, press `[Alt] + [Ctrl] + [F1]` and login by virtual console (CUI environment).

2. Execute `$sudo service lightdm stop` to kill X server temporarily.

3. Execute `$sudo sh NVIDIA-***.run`  or `$sudo sh NVIDIA-***.run --no-opengl-files` (on laptops that have both integrated graphic card and NVIDIA-GPU).

    _NOTE:_
    **DO NOT run the NVIDIA configuration for X windowing system at the end of the installation of the GPU driver on laptop**,
    since your integrated graphic card will be used to display the desktop.
    The NVIDIA card will run whenever needed automatically.

4. Reboot system


Install CUDA
------------
(You can download the latest CUDA installer (.run file) from <https://developer.nvidia.com/cuda-downloads>)

1. Execute `$sudo sh cuda_***.run`
   You don't have to install GPU driver contained in CUDA installer as you have already installed the latest one in the previous section.

2. Once the installation completes, export PATH and LD_LIBRARY_PATH according to the installer message.
   EX.
   open `~/.bashrc` with your favorite text editor and add these two lines:
   ```bash
   export PATH=/usr/local/cuda/bin:$PATH
   export LD_LIBRARY_PATH=/usr/local/cuda/lib64:$LD_LIBRARY_PATH
   ```

Some additional packages maybe required in order to fully compile CUDA samples:
`$sudo apt-get install freeglut3-dev build-essential libx11-dev libxmu-dev libxi-dev libgl1-mesa-glx libgl1-mesa-dev`

If you receive a compiler error such as `/usr/bin/ld: cannot find -lGL`, this command may resolve it:
```bash
$sudo ln -s /usr/lib/libGL.so.1 /usr/lib/libGL.so
```

Source: https://github.com/autowarefoundation/autoware/wiki/NVIDIA-Driver

https://web.archive.org/web/20190620095443/https://github.com/autowarefoundation/autoware/wiki/NVIDIA-Driver


Install SSDCAFE
=========================

Source: https://github.com/autowarefoundation/autoware/blob/master/ros/src/computing/perception/detection/vision_detector/packages/vision_ssd_detect/README.md

### Modifications
Comment out “-gencode arch=compute_20,code=sm_20 \” in Makefile.config

sudo apt install liblapack-dev liblapack3 libopenblas-base libopenblas-dev

sudo apt-get install libgflags-dev libgoogle-glog-dev liblmdb-dev

### Fix `hdf5` naming problem
Your machine may report the following error when compiling Caffe even though `libhdf5-serial-dev` package has been already installed in it.
```
./include/caffe/util/hdf5.hpp:6:18: fatal error: hdf5.h: No such file or directory
```
This is because of change of default path and name of `hdf5` head files and libraries in Ubuntu 15.10. To solve this problem, we can simply modify `Makefile` files. 

Append `/usr/include/hdf5/serial/` to `INCLUDE_DIRS` at line 85 in `Makefile.config`.
```
--- INCLUDE_DIRS := $(PYTHON_INCLUDE) /usr/local/include
+++ INCLUDE_DIRS := $(PYTHON_INCLUDE) /usr/local/include /usr/include/hdf5/serial/
```

Modify `hdf5_hl` and `hdf5` to `hdf5_serial_hl` and `hdf5_serial` at line 173 in `Makefile`
```
--- LIBRARIES += glog gflags protobuf boost_system boost_filesystem m hdf5_hl hdf5
+++ LIBRARIES += glog gflags protobuf boost_system boost_filesystem m hdf5_serial_hl hdf5_serial
```

Source: https://gist.github.com/wangruohui/679b05fcd1466bb0937f#fix-hdf5-naming-problem

### Issue about the new models

https://github.com/autowarefoundation/autoware/issues/1020

