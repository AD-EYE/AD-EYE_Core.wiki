### General guide

https://github.com/autowarefoundation/autoware/blob/master/ros/src/computing/perception/detection/vision_detector/packages/vision_ssd_detect/README.md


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

