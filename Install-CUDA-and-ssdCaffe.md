Installation of NVIDIA Driver, CUDA and cuDNN
=============================================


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

3. Remove all nvidia packages: `$sudo apt-get remove --purge nvidia*`.

4. Execute `$sudo sh NVIDIA-*.run`  or `$sudo sh NVIDIA-*.run --no-opengl-files` (on laptops that have both integrated graphic card and NVIDIA-GPU).

    _NOTE:_
    **DO NOT run the NVIDIA configuration for X windowing system at the end of the installation of the GPU driver on laptop**,
    since your integrated graphic card will be used to display the desktop.
    The NVIDIA card will run whenever needed automatically.

5. Reboot system


Install CUDA
------------
(You can download the CUDA installer later (.run file) from <https://developer.nvidia.com/cuda-downloads>. Take a version <= 10.0 to avoid issues with autoware)

1. Execute `$sudo sh cuda_***.run`
   You don't have to install GPU driver contained in CUDA installer as you have already installed the latest one in the previous section.

2. Once the installation completes, export PATH and LD_LIBRARY_PATH according to the installer message.
   EX.
   open `~/.bashrc` with your favorite text editor and add these two lines:
   ```bash
   export PATH=/usr/local/cuda/bin:$PATH
   export LD_LIBRARY_PATH=/usr/local/cuda/lib64:$LD_LIBRARY_PATH
   ```

Some additional packages may be required in order to fully compile CUDA samples:
`$sudo apt-get install freeglut3-dev build-essential libx11-dev libxmu-dev libxi-dev libgl1-mesa-glx libgl1-mesa-dev`

If you receive a compiler error such as `/usr/bin/ld: cannot find -lGL`, this command may resolve it:
```bash
$sudo ln -s /usr/lib/libGL.so.1 /usr/lib/libGL.so
```

Source: https://github.com/autowarefoundation/autoware/wiki/NVIDIA-Driver

https://web.archive.org/web/20190620095443/https://github.com/autowarefoundation/autoware/wiki/NVIDIA-Driver


Install cuDNN
-------------

CuDNN could be useful if you have to do heavy GPU computation (like Deep Learning stuff). Everything's really well explained in the source link and no bugs were encountered during the installation and verification process.

Source: https://docs.nvidia.com/deeplearning/sdk/cudnn-install/index.html

https://web.archive.org/save/https://docs.nvidia.com/deeplearning/sdk/cudnn-install/index.html

Install SSDCAFE
=========================

1. Complete the [pre-requisites](http://caffe.berkeleyvision.org/install_apt.html). Make sure the version of OpenCV that you've installed is at least 2.4.10.

**NOTE:** From this step, you can download a script to automatically install ssdCaffe. This script is located in the dev branch, in the Helper Script folder. **WARNING:** For it to work, you have to have installed cuDNN (see previously) and openCV must be version 2. If you have version 3, this is not a big issue as you can modify a file to take this into account (see the script for further information). If the installation doesnt work, it may be because of the line `make distribute` which can be responsible for some bugs (especially when opencv version 2.x is installed). You should comment out this particular line **if** the installation doesnt work.



2. Clone the SSD Caffe fork in your home directory (CMake files will be looking for it there).
```
% git clone -b ssd https://github.com/weiliu89/caffe.git ssdcaffe
% cd ssdcaffe
% git checkout 4817bf8b4200b35ada8ed0dc378dceaf38c539e4
```

3. Follow the authors' instructions to complete the pre-requisites for compilation: http://caffe.berkeleyvision.org/installation.html#compilation

4. Compile Caffe:
```
make && make distribute
```

5. Add the following line to the .bashrc file:
```
export LD_LIBRARY_PATH=/home/adeye/ssdcaffe/build/lib:$LD_LIBRARY_PATH
```

Once compiled, run from the terminal, or launch from RunTimeManager:

```
% roslaunch vision_ssd_detect vision_ssd_detect network_definition_file:=/PATH/TO/deploy.prototxt pretrained_model_file:=/PATH/TO/model.caffemodel
```
Remember to modify the launch file located inside
`AUTOWARE_BASEDIR/ros/src/computing/perception/detection/vision_detector/packages/vision_ssd_detect/launch/vision_ssd_detect.launch`
and point the network and pre-trained models to your paths.


## Launch file params

|Parameter| Type| Description|Default|
----------|-----|--------|---|
|`use_gpu`|*Bool* |Whether to use or not GPU acceleration.|`true`|
|`gpu_device_id`|*Integer*|ID of the GPU to be used.|`0`|
|`score_threshold`|*Double*|Value between 0 and 1. Defines the minimum score value to filter detections.|`0.5`|
|`network_definition_file`|*String*|Path to the prototxt file .|`$SSDCAFFEPATH/models/VGGNet/VOC0712/SSD_512x512/deploy.prototxt`|
|`pretrained_model_file`|*String*|Path to the prototxt file .|`$SSDCAFFEPATH/models/VGGNet/VOC0712/SSD_512x512/VGG_VOC0712_SSD_512x512_iter_120000.caffemodel`|
|`camera_id`|*String*|Camera ID to subscribe, i.e. `camera0`|`/`|
|`image_src`|*String*|Name of the image topic to subscribe to|`/image_raw`|

Source: http://caffe.berkeleyvision.org/installation.html#compilation

https://web.archive.org/web/20190703125543/http://caffe.berkeleyvision.org/installation.html

## Notes

Remember to modify the `deploy.prototxt` to use the **FULL PATH** to the VOC label prototxt file.

Open the file `$SSDCAFFEPATH/models/VGGNet/VOC0712/SSD_512x512/deploy.prototxt`

**Change line `1803` to point to the full path of the `labelmap_voc.prototxt` file.**

Source: https://github.com/autowarefoundation/autoware/blob/master/ros/src/computing/perception/detection/vision_detector/packages/vision_ssd_detect/README.md

### Modifications
Comment out “-gencode arch=compute_20,code=sm_20 \” in Makefile.config.
_NOTE: Removing the next line containing "...compute_20..." may also be necessary._

sudo apt install liblapack-dev liblapack3 libopenblas-base libopenblas-dev

sudo apt-get install libgflags-dev libgoogle-glog-dev liblmdb-dev

### LMDB issues:
Problem:

    In file included from src/caffe/util/db.cpp:3:0:
    ./include/caffe/util/db_lmdb.hpp:8:18: fatal error: lmdb.h: No such file or directory
    compilation terminated.

Solution: Run `sudo apt-get install liblmdb-dev`

### Make: protoc issue:
Problem:

    make: protoc: Command not found

Solution: `sudo apt-get install protobuf-compiler`

### Fix `hdf5` naming problem
Your machine may report the following error when compiling Caffe even though `libhdf5-serial-dev` package has been already installed in it.
```
./include/caffe/util/hdf5.hpp:6:18: fatal error: hdf5.h: No such file or directory
```
This is because of change of default path and name of `hdf5` head files and libraries in Ubuntu 15.10. To solve this problem, we can simply modify `Makefile` files.

Append `/usr/include/hdf5/serial/` to `INCLUDE_DIRS` at line 92 in `Makefile.config`.
```
--- INCLUDE_DIRS := $(PYTHON_INCLUDE) /usr/local/include
+++ INCLUDE_DIRS := $(PYTHON_INCLUDE) /usr/local/include /usr/include/hdf5/serial/
```

Modify `hdf5_hl` and `hdf5` to `hdf5_serial_hl` and `hdf5_serial` at line 181 in `Makefile`
```
--- LIBRARIES += glog gflags protobuf boost_system boost_filesystem boost_regex m hdf5_hl hdf5
+++ LIBRARIES += glog gflags protobuf boost_system boost_filesystem boost_regex m hdf5_serial_hl hdf5_serial
```

Source: https://gist.github.com/wangruohui/679b05fcd1466bb0937f#fix-hdf5-naming-problem

### Fix "undefined reference to boost:: ..."

Just add `boost_regex` to the `LIBRARY` line (line 181) in `Makefile`.
```
--- LIBRARIES += glog gflags protobuf boost_system boost_filesystem boost_regex m hdf5_serial_hl hdf5_serial
+++ LIBRARIES += glog gflags protobuf boost_system boost_filesystem boost_regex m hdf5_serial_hl hdf5_serial
```

Source: https://github.com/rbgirshick/fast-rcnn/issues/52

### Fix "undefined reference to cv2:: ..."

Make sure to have a compatible version of cv2 installed. In my case, the problem has been solved by installing the 2.4.13 and note that the 2.4.9 doesn't seem to work.

### Fix "undefined reference to cv::VideoCapture::... / cv::VideoWriter::..."

This occurs when some _libopencv_ are not included as libraries.

Solution : Edit the _Makefile_ as follows.
    Go to the line 204, after some conditional statements, just before \
    "`PYTHON_LIBRARIES ?= boost_python python2.7`" \
    And add the following line : `LIBRARIES += opencv_videoio opencv_imgcodecs`

_Note :_ By adding only `opencv_videoio` without `opencv_imgcodecs`, you will have a \
`undefined reference to symbol '_ZN2cv6imreadERKNS_6StringEi'` error. \
Which can be fixed by adding `opencv_imgcodecs` to the _LIBRARIES_


### Fix "numpy/arrayobject.h: No such file or directory"

Add to `Makefile.config` the path where numpy is installed line 64. In my case, I had to do the following change:
```
--- PYTHON_INCLUDE := /usr/include/python2.7 \
		/usr/lib/python2.7/dist-packages/numpy/core/include \
+++ PYTHON_INCLUDE := /usr/include/python2.7 \
		/usr/lib/python2.7/dist-packages/numpy/core/include \
                /usr/local/lib/python2.7/dist-packages/numpy/core/include
```

### Fix "[vision_ssd_detect-18] process has died..."

I do not know if these two fixes effectively resolve the bug but I did that and it worked afterwards.

First, add `-gencode arch=compute_XX,code=sm_XX` to the CUDA_ARCH line 35 by replacing XX by the correct number (e.g. 75 for RTX GPU).

In some cases, the library `libcaffe.so.1.0.0-rc3` is not found at execution time. To solve it:

In the bashrc file, in addition to the CUDA path in the LD_LIBRARY_PATH variable, add the path to the file `libcaffe.so.1.0.0-rc3` and separate the two paths with a colon. For me, it was:

```
export LD_LIBRARY_PATH=/usr/local/cuda/lib64:/home/adeye/ssdcaffe/build/lib:$LD_LIBRARY_PATH
```

### Fix Gflags/glog issues

Error :
`In files included from src/caffe/net.cpp
./include/caffe/common.hpp:_numberofline_:_numberofline_ fatal error: gflags/gflags.h **OR** glog/logging.h: No such file or directory compilation terminated
recipe for target build_release/src/caffe/net.o failed`

Fix : sudo apt-get install libgflags-dev 
and
sudo apt install libgoogle-glob-dev

### Fix opencv_imgcodecs opencv_videoio issues:

Error :
`/usr/bin/ld: cannot find -lopencv_imgcodecs
/usr/bin/ld: cannot find -lopencv_videoio
collect2: error: ld returned 1 exit status
Makefile:_numberofline_: recipe for target .build_release/lib/libcaffe.so.1.0.0-rc5 failed
make: *** [.build_release/lib/libcaffe.so.1.0.0-rc5] Error 1`

Fix : Open the **Makefile** with your favorite text editor and locate the following line: `LIBRARIES += glog gflags ....` and add opencv_imgcodecs to it

### Issue about the new models

https://github.com/autowarefoundation/autoware/issues/1020



Problems related to Cuda and graphics drivers
--------------------------------------------------

### Login Loop

After updating the Ubuntu Kernel due to a security patch, the computer might get to a login loop. In that case, it is not possible to login into the user account.

The fix to this problem is to reinstall the NVIDIA Drivers using the virtual console (Ctrl)+(Alt)+(F1).


### Computer stuck on boot screen

If the computer does not start after but hangs with an underscore in the top left corner after installing the graphics driver or Cuda it is likely the Kernel version of the graphics driver is not the same as the Client one, the nvidia package installed (nvidia-version_number, can be found using `apt list --installed | grep nvidia`).

To solve this issue restart the computer and choose the advanced Ubuntu options on the Grub menu and select the first recovery mode option. In the recovery menu select root. Having now access to the command line, remove all nvidia packages using:

`apt-get remove --purge nvidia*`.

Rebooting should now work. Type  `reboot`.
No graphics driver are installed anymore so install the driver corresponding to the Kernel version (see next part to find the Kernel version).

#### Finding nvidia versions after solving the unable to boot issue

The issue causing the computer to be stuck at boot is generally caused by a mismatch between the Client version (the one in the apt-get packages) and the Kernel one.

To investigate the problem, run the script **nvidia-bug-report.sh** (more information [here](https://helpmanual.io/help/nvidia-bug-report.sh/), path: ``/usr/bin/nvidia-bug-report.sh ``). It will generate a log archive in the working directory. In this log file, look for (ctrl + F) "_API mismatch_". This line will indicate both the Client and the Kernel versions when issues occured (look for the last occurence of issues). The client version has been uninstalled during the previous step so it has to be reinstalled with a version matching the Kernel one `$ sudo apt-get install nvidia-version_number`.

source: https://forums.developer.nvidia.com/t/cuda-9-1-on-ubuntu-16-04-installed-but-devicequery-fails/66945




### Cuda is not working when trying to run the Caffe tests or to compile autoware

To investigate if Cuda is installed and working properly follow the next steps.



Check the graphics driver version driver:

    $ cat /proc/driver/nvidia/version
         NVRM version: NVIDIA UNIX x86_64 Kernel Module  430.26  Tue Jun  4 17:40:52 CDT 2019
         GCC version:  gcc version 5.4.0 20160609 (Ubuntu 5.4.0-6ubuntu1~16.04.12) 

Check the CUDA Toolkit version:

    $ nvcc -V
         nvcc: NVIDIA (R) Cuda compiler driver
         Copyright (c) 2005-2018 NVIDIA Corporation
         Built on Sat_Aug_25_21:08:01_CDT_2018
         Cuda compilation tools, release 10.0, V10.0.130


Verify the ability to compile cuda samples:

        cd ~/
        apt-get install cuda-samples-10-0 -y #if not installed
        cd /usr/local/cuda-10.0/samples
        make


Run CUDA GPU jobs by executing the ``deviceQuery`` program:


    $ '/usr/local/cuda-10.0/samples/bin/x86_64/linux/release/deviceQuery' 
         /usr/local/cuda-10.0/samples/bin/x86_64/linux/release/deviceQuery Starting...

         CUDA Device Query (Runtime API) version (CUDART static linking)

         Detected 1 CUDA Capable device(s)

         Device 0: "GeForce RTX 2080 Ti"
           CUDA Driver Version / Runtime Version          10.2 / 10.0
           CUDA Capability Major/Minor version number:    7.5
           Total amount of global memory:                 11016 MBytes (11551440896 bytes)
           (68) Multiprocessors, ( 64) CUDA Cores/MP:     4352 CUDA Cores
           GPU Max Clock rate:                            1545 MHz (1.54 GHz)
           Memory Clock rate:                             7000 Mhz
           Memory Bus Width:                              352-bit
           L2 Cache Size:                                 5767168 bytes
           Maximum Texture Dimension Size (x,y,z)         1D=(131072), 2D=(131072, 65536), 3D=(16384, 16384, 16384)
           Maximum Layered 1D Texture Size, (num) layers  1D=(32768), 2048 layers
           Maximum Layered 2D Texture Size, (num) layers  2D=(32768, 32768), 2048 layers
           Total amount of constant memory:               65536 bytes
           Total amount of shared memory per block:       49152 bytes
           Total number of registers available per block: 65536
           Warp size:                                     32
           Maximum number of threads per multiprocessor:  1024
           Maximum number of threads per block:           1024
           Max dimension size of a thread block (x,y,z): (1024, 1024, 64)
           Max dimension size of a grid size    (x,y,z): (2147483647, 65535, 65535)
           Maximum memory pitch:                          2147483647 bytes
           Texture alignment:                             512 bytes
           Concurrent copy and kernel execution:          Yes with 3 copy engine(s)
           Run time limit on kernels:                     Yes
           Integrated GPU sharing Host Memory:            No
           Support host page-locked memory mapping:       Yes
           Alignment requirement for Surfaces:            Yes
           Device has ECC support:                        Disabled
           Device supports Unified Addressing (UVA):      Yes
           Device supports Compute Preemption:            Yes
           Supports Cooperative Kernel Launch:            Yes
           Supports MultiDevice Co-op Kernel Launch:      Yes
           Device PCI Domain ID / Bus ID / location ID:   0 / 66 / 0
           Compute Mode:
              < Default (multiple host threads can use ::cudaSetDevice() with device simultaneously) >

         deviceQuery, CUDA Driver = CUDART, CUDA Driver Version = 10.2, CUDA Runtime Version = 10.0, NumDevs = 1
         Result = PASS



If either the compilation or the ``deviceQuery`` program fail then there is an issue with the Cuda installation or with the graphics driver.

source: https://xcat-docs.readthedocs.io/en/stable/advanced/gpu/nvidia/verify_cuda_install.html

***
##### Next step: [Install Autoware and AD EYE](Install-Autoware-and-AD-EYE)<br/>Back to the overview: [Installation](Installation)