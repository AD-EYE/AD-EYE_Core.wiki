This page is a concatenation of all the others for easy ctrl-f.
The underlined text ending by .md represents the name of the file containing the text that follows
___
<ins>
Add-road-and-actors-to-Pex-file.md
</ins>


# Process to add road or actor on the Pex file

Create a new experiment with Prescan or use existing one.

Copy Matlab files `add_nametoadd` and `writenametoaddToPexFile` where nametoadd is the name of the road or actor you would like to add, like BezierRoad. Paste in on the same folder than your experiment. 
You also need to have Matlab files `xml2struct` and `strcut2xml` on this folder. 

You need to have a template experiment. The variable `pathToTemplatePex = ['C:\Users\adeye\Desktop\real_world_data\TemplatePexFile\TemplatePexFile.pex'];` at the end of the Matlab file `add_nameoftheroad`need to have the good path to the template experiment. The template pex file must contain the road or the actor, you would like to add on your experiment.

On the Matlab file `add_nameoftheroad` change information of the road like you would. For example, you can change orientation and position of the road.

# Information neceessary to put correctly on Pex file
## Bezier road


 To add bezier road you need: 
* position of the road (coordinate x1 y1 z1 on the picture) [meter]
* orientation of the road (angle between x axis of the road and x axis of the map) (angle b on the picture) [radian]
* relative heading of the road (correspond to the angle α on the picture) [radian]
* difference between end and start coordinate of the raod (corresponding to ΔX, Δy and Δz on the picture). We use the road frame and not the current frame. So coordinate in this frame [meter]
* Entry tension and exit tension [meter]

## Flex road


To add flex road you need:
* position of the road (coordinate x1 y1 z1 on the picture) [meter]
* orientation of the road (angle between x axis of the road and x axis of the map) (angle b on the picture) [radian]
* relative heading of the road (correspond to the angle α on the picture) [degree]
* difference between end and start coordinate of the raod (corresponding to ΔX, Δy and Δz on the picture). We use the road frame and not the current frame. So coordinate in this frame [meter]
* characteristics of turns: position [meter], entry tension [meter], exit tension [meter], heading [radian]. 

## X and Y crossing


To add X or Y crossing you need:

* position of the road (coordinates x1 y1 z1 on the picture) [meter]
* orientation of the road (angle between x axis of the road and x axis of the map) [radian]
* type of the road i.e. 'Y' or 'X'
* angle between x axis of the road and the branch for all branches. (a, b, c, d on the picture) [radian]

## Roundabout


To add roundabout you need:
* position of the road (coordinates x1 y1 z1 on the picture) [meter]
* orientation of the road (angle between x axis of the road and x axis of the map) [radian]
* angle between x axis of the road and the branch for all branches. (a,b,c,d on the picture) [radian]

## Actors

To add actors you need:
* type of actor. For exemple, 'car' or 'tree'
* position of the actor [meter]
* orientation of the actor if it is not a tree

# Possible errors and important information

## Prescan visualisation

Matlab codes don't permit to update the visualisation in Prescan. If you has open the experiment before run the script, you need to close it and open again. After, build the map. 

## Possible errors


When you build the map, it is possible an index error appear, like in the picture. To fix that, you need to click on autofix numerical id's. Then build again. 


___
<ins>
AD-EYE-on-PX2.md
</ins>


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

[Install DRIVE with SDK Manager](https://docs.nvidia.com/sdk-manager/install-with-sdkm-drive/index.html) provides the step-by-step installation guide for using the SDK Manager. Note that during the installation you will be asked in SDK-Manager about the HARDWARE CONFIGURATION at STEP 01, if you want to use Nsight toolkit for monitoring GPU usage, please select both "Host Machine" and "Target Hardware(PX2 AutoChauffeur)". The reason is in the later section [Measuring GPU utilization and performance](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/AD-EYE-on-PX2#measuring-gpu-utilisation-and-performance). During the flashing process: connecte the **USB 2.0 for Debug(PX2 interface)** and the host PC with USB A-A cable.(Source: [Hardware QuickStart Guides](https://docs.nvidia.com/drive/driveinstall_docs/#developertools/mobile/driveinstall/linux/5.0.5.0b/sdk/start_docs.htm%3FTocPath%3D_____4)-->DRIVE PX 2 AutoChauffeur)


Source: https://devtalk.nvidia.com/default/topic/1066116/gpu-driver-of-px2-autochauffeur-p2379-/ 

If the lower version of CUDA is needed, choose past versions of SDK to flash the board.

Source: https://devtalk.nvidia.com/default/topic/1066757/zed-camera-working-on-drive-px-2/

## ROS Kinetic
Follow the instruction below

[Install ROS Kinetic](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-ROS-Kinetic)

Errors you might meet:

1. If broken ROS dependencies show up when installing ROS or when running the simulation they can be fixed by executing:
```
sudo apt install ros-kinetic-'name of package'
```
In our case we had a rviz package missing which got fixed by executing:
```
sudo apt install ros-kinetic-jsk-rviz-plugins
```
2. When you run `sudo apt-get install ros-kinetic-desktop-full`, you might get this error: 
```
Reading package lists... Done

Building dependency tree

Reading state information... Done

Some packages could not be installed. This may mean that you have requested an impossible situation or if you are using the unstable distribution that some required packages have not yet been created or been moved out of Incoming. The following information may help to resolve the situation:

The following packages have unmet dependencies:  ros-kinetic-desktop-full :

Depends: ros-kinetic-desktop but it is not going to be installed

Depends: ros-kinetic-perception but it is not going to be installed

Depends: ros-kinetic-simulators but it is not going to be installed E: Unable to correct problems, you have held broken packages.
```
You should run `sudo apt-get install aptitude` 
`sudo aptitude install libssl-dev` to downgrade the version of libssl-dev

(Tip: It's very important to notice "0 to remove" of the provided solution, if it's not, rerun this command again)
```
adeye@tegra-ubuntu:/etc/apt/sources.list.d$ sudo aptitude install libssl-dev
The following NEW packages will be installed:
  libssl-dev{b} libssl-doc{a} 
0 packages upgraded, 2 newly installed, 0 to remove and 30 not upgraded.
Need to get 1,077 kB/2,123 kB of archives. After unpacking 9,388 kB will be used.
The following packages have unmet dependencies:
 libssl-dev : Depends: libssl1.0.0 (= 1.0.2g-1ubuntu4.2) but 1.0.2g-1ubuntu4.5 is installed.
The following actions will resolve these dependencies:

     Keep the following packages at their current version:
1)     libssl-dev [Not Installed]                         

Accept this solution? [Y/n/q/?] n
The following actions will resolve these dependencies:

     Install the following packages:                                            
1)     libssl-dev [1.0.2g-1ubuntu4 (xenial)]                                    

     Downgrade the following packages:                                          
2)     libssl1.0.0 [1.0.2g-1ubuntu4.5 (<NULL>, now) -> 1.0.2g-1ubuntu4 (xenial)]

Accept this solution? [Y/n/q/?] y
The following packages will be DOWNGRADED:
  libssl1.0.0 
The following NEW packages will be installed:
  libssl-dev libssl-doc{a} 
0 packages upgraded, 2 newly installed, 1 downgraded, 0 to remove and 30 not upgraded.
Need to get 2,849 kB of archives. After unpacking 9,457 kB will be used.
Do you want to continue? [Y/n/?] y
Get: 1 http://ports.ubuntu.com/ubuntu-ports xenial/main arm64 libssl1.0.0 arm64 1.0.2g-1ubuntu4 [726 kB]
Get: 2 http://ports.ubuntu.com/ubuntu-ports xenial/main arm64 libssl-dev arm64 1.0.2g-1ubuntu4 [1,046 kB]
Get: 3 http://ports.ubuntu.com/ubuntu-ports xenial-security/main arm64 libssl-doc all 1.0.2g-1ubuntu4.15 [1,077 kB]
Fetched 2,849 kB in 0s (5,572 kB/s)   
Preconfiguring packages ...
dpkg: warning: downgrading libssl1.0.0:arm64 from 1.0.2g-1ubuntu4.5 to 1.0.2g-1ubuntu4
(Reading database ... 166815 files and directories currently installed.)
Preparing to unpack .../libssl1.0.0_1.0.2g-1ubuntu4_arm64.deb ...
Unpacking libssl1.0.0:arm64 (1.0.2g-1ubuntu4) over (1.0.2g-1ubuntu4.5) ...
Selecting previously unselected package libssl-dev:arm64.
Preparing to unpack .../libssl-dev_1.0.2g-1ubuntu4_arm64.deb ...
Unpacking libssl-dev:arm64 (1.0.2g-1ubuntu4) ...
Selecting previously unselected package libssl-doc.
Preparing to unpack .../libssl-doc_1.0.2g-1ubuntu4.15_all.deb ...
Unpacking libssl-doc (1.0.2g-1ubuntu4.15) ...
Processing triggers for libc-bin (2.23-0ubuntu11) ...
Processing triggers for man-db (2.7.5-1) ...
Setting up libssl1.0.0:arm64 (1.0.2g-1ubuntu4) ...
Setting up libssl-dev:arm64 (1.0.2g-1ubuntu4) ...
Setting up libssl-doc (1.0.2g-1ubuntu4.15) ...
Processing triggers for libc-bin (2.23-0ubuntu11) ...
```


## ssdCaffe
Follow the steps here: [Install SSDCAFE](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-CUDA-and-ssdCaffe#install-ssdcafe) and most of the errors met and their solutions can be found in the same website in [Note](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-CUDA-and-ssdCaffe#notes) section. 
### Fix error: Permission denied: "/home/adeye/ssdcaffe/results/SSD_512X512"   [vision_ssd_detect-19] process has died
Solution: the path to vision-ssd-detect is incorrect, it should be changed to the correct path. The path is set by the file deploy.prototxt which should be found in a path similar to what we found: `/home/nvidia/AD-EYE_Core/AD-EYE/Data/ssdcaffe_models/AD-EYE_SSD_Model/SSD_512x512`. The folder path code in deploy.prototxt can be found at lines 1821, 1824 and 1825. If you cannot find the file or line simply use the linux grep command, e.g. grep `-Hrn 'search term' path/to/files` where path/to/files can be omitted if you're already in the correct folder.

### Fix "[vision_ssd_detect-18] process has died..."
If the methods given [here](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-CUDA-and-ssdCaffe#fix-vision_ssd_detect-18-process-has-died) doesn't work, another method can be tried: create a file `caffe.conf` in the folder `/etc/ld.so.conf.d`; add the path of `libcaffe.so.1.0.0-rc3` into the file `caffe.conf`; run `sudo ldconfig`.

### Note
1. As a complement to this [Modifications](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-CUDA-and-ssdCaffe#modifications); for PX2, `sm=61` and `sm=62`. 
2. During the compilation process, `make runtest` will report several broken tests, but this won't cause a real error on PX2.

Source: https://devtalk.nvidia.com/default/topic/1066619/errors-when-build-the-single-shot-detector-ssd-on-px2/

## Autoware and AD-EYE
[Install Autoware and AD EYE](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Install-Autoware-and-AD-EYE)
### Fix error: Missing package while installing Autoware
Error message: `cmake error at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:83  Could not find a package configuration file provided by "autoware_build_flags"`

Solution: `sudo apt-get update`, `sudo apt-get install -y` + your missing package name
### 

# Testing
If the connection/communication between the prescan computer (host) and the PX2 is not working but no error messages are displayed on the host computer, it is most likely due to the argument of the command used to setup the connection. The command used is `rosinit('IP_OF_COMPUTER')` where IP_OF_COMPUTER can either be the network address or the set name associated with the IP. Due to a Prescan bug, the command should always use the name which is, unless changed, "tegra-ubuntu". To associate the IP with a name add the IP address and name to the file `C:\Windows\System32\drivers\etc\hosts`.

## Measuring GPU utilization and performance 
NVIDIA Nsight systems tools (including nvprof and nsight visual profiler) are performance tools provided by NVIDIA. They are part of the CUDA toolkit which should already be installed when the PX2 is flashed (the steps under Driver and CUDA, also given [here](https://docs.nvidia.com/sdk-manager/install-with-sdkm-drive/index.html))

Note however, that the tools can only be used remotely to profile the PX2 via an SSH connection between the host and target hardware (PX2). If the PX2 is flashed using an SDK manager, on the host, the SDK manager will install the CUDA toolkit that matches the one installed on the target, it's important that they match. The CUDA toolkits and nsight systems performance tools that can be downloaded directly from the website are not supported on the PX2. Please refer to the link below:
https://devtalk.nvidia.com/default/topic/1052052/profiling-drive-targets/connection-error/

Nvidia Nsight systems via SSH connection was not used here because the profiling process needs to be able to terminate and restart the application multiple times. This is problematic since we would need to terminate and restart the prescan simulation as well but this is difficult because we have no control or knowledge of when the tool is doing this.

## Using nvprof and nsight visual profiler 
You can generate a timeline using nvprof in the terminal, locally on the PX2. However, to visualise and get some statistics and recommendations of optimisations, use the host computer, import the timeline  into visual profiler to get some statistics on gpu utilisation of cuda applications(nodes).

on target run:
`nvprof --export-profile <path/to/file/timeline%p.prof> --profile-child-processes roslaunch adeye manager.launch`

move files to any directory of your choice on host: 
go to directory where the files are saved and run the following
`/usr/local/cuda-9.2/libnvvp/nvvp <timeline#.prof>`
where `<timeline#.prof>` with correct filename and `/usr/local/cuda-9.2/libnvvp/nvvp` is the path to the visual profiler in the CUDA toolkit installed by the SDK manager.

For more information on nvprof and visual profiler refer to the NVIDIA documentation website: https://docs.nvidia.com/cuda/profiler-users-guide/index.html
Please also note that `tegrastats` does not provide correct dGPU statistics on the Drive PX2. 

## GPU memory usage
By compiling the code in the file _gpustats.cu_ and running the executable file, information about all present GPUs will be printed in the terminal followed by the memory usage in percentage for the currently used GPU. To compile the code, execute the following command in the terminal. **Note:** CUDA has to be installed before doing this step.
```
nvcc /path to file/gpustats.cu -o gpustats
```

To execute the runnable file created, execute the following command.
```
./path to file/gpustats
```

As stated above, the program starts by retrieving and printing the info for the present GPUs. It does so by using a function from the CUDA Runtime API which returns a [cudaDeviceProp](https://docs.nvidia.com/cuda/archive/9.1/cuda-runtime-api/structcudaDeviceProp.html#structcudaDeviceProp) structure containing 69 data fields corresponding to the GPU. The function is executed on the host (CPU) and is stated as follows.
```
cudaGetDeviceProperties(cudaDeviceProp* prop, int  device)
```

where `*prop` is a pointer to a cudaDeviceProp structure and `device` is the id of the wanted device. More information on what data fields are available in the structure and more information about the function could be found [here](https://docs.nvidia.com/cuda/archive/9.1/cuda-runtime-api/group__CUDART__DEVICE.html#group__CUDART__DEVICE_1g1bf9d625a931d657e08db2b4391170f0).

After retrieving and printing the GPU info the program continues into a loop that retrieves the free and total device memory which is used to later calculate the used memory. Before calculating and printing the memory usage the program retrieves the device currently being used. All functions used can be found in the [CUDA Runtime API](https://docs.nvidia.com/cuda/archive/9.1/cuda-runtime-api/index.html). 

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



___
<ins>
Autonomous-Driving-Intelligence-(ADI).md
</ins>


## Architecture

In the current state the Autonomous Driving Intelligence (ADI) is composed of two separate control channels:
- The nominal channel
- The safety channel

The ADI is entirely running using ROS as a middleware. The channels define different frames that are described [here](Frames-Description).



### The nominal channel

The nominal channel is the channel in control during nominal conditions. It is based on the open source project Autoware.



A deeper description of the **detection** stack can be found [here](Detection).

### The safety channel

The safety channel was entirely developed at KTH. Its role is to monitor the nominal channel and to make sure it stays within its operational envelope.

It has a basic perception stack that uses a euclidean clustering node on the Lidar's data and adds the hull of of the detected clusters to a layer of the gridmap. This gridmap is then flattened and used by the safe stop motion planner (SSMP).


## ROS structure and features

To start the different components several launch files were made. Those files correspond to features of the ADI.

| Feature name |
|   :---:  |
| Recording |
| Map |
| Sensing |
| Localization |
| Fake_Localization |
| Detection |
| Mition_Planning |
| Motion_Planning |
| Switch |
| SSMP |
| Rviz |
| Experiment specific recording |

The manager node is in charge of starting and stopping those features according to a [state machine](RCV-state-machine).


## Model of the Platform

To see a representation of the system refer to [https://gits-15.sys.kth.se/AD-EYE/ADI_Capella](https://gits-15.sys.kth.se/AD-EYE/ADI_Capella) where the whole platform has been modeled.

This model can be compared  with what is running in real time using the `rqt_graph` command (see [here](http://wiki.ros.org/rqt_graph) for more information).

___
<ins>
BugAutoware.md
</ins>


# Bug report following the installation of Autoware : 


Every dependency correctly installed (cf wiki) and the following software:

- Ros Kinetic

- Ubuntu 16,04

- CUDA 10.1 

- QT 5.5.1

## Bugs encountered

During the installation of Autoware (w/ the repo AD-EYE_Core on git), 5 bugs were encountered : 


- **The imported target “vtkRenderingPythonTkwidgets” references the file “/usr/lib/x86_64-linux-gnu/lib vtkRenderingPythonTkwidgets.so “ but the file does not exist. 

**Possible reasons : etc etc**

_Fixed_ 

By installing the right package (being libvtk6-dev check this website 
https://packages.ubuntu.com/search?suite=trusty&arch=any&mode=exactfilename&searchon=contents&keywords=libvtkRenderingPythonTkWidgets.so to see which package you should install depending on the path written in the error) AND if this doesnt work by creating a Symlink of this package with the command : 

`sudo ln -s /usr/lib/python2.7/dist-packages/vtk/libvtkRenderingPythonTkWidgets.x86_64-linux-gnu.so /usr/lib/x86_64-linux-gnu/libvtkRenderingPythonTkWidgets.so`


***

- **The imported target “vtk” references the file “/usr/bin/vtk “ but the file does not exist.**
 
  **Possible reasons : etc etc**

_Fixed_

w/ 
`sudo update-alternatives --install /usr/bin/vtk vtk /usr/bin/vtk6 10`


***


- **CMake Error at /usr/lib/x86_64-linux-gnu/cmake/Qt5Gui/Qt5GuiConfig.cmake:27 (message):**

  **The imported target "Qt5::Gui" references the file**

  **"/usr/lib/x86_64-linux-gnu/libEGL.so"**

  **but this file does not exist.  Possible reasons include:**

     **- The file was deleted, renamed, or moved to another location.**

     **- An install or uninstall procedure did not complete successfully.**

     **- The installation package was faulty and contained...**

But in facts this file exists. And I had the same problem with **libGL** (instead of **libEGL**) just after that. 

_Fix :_

To solve it, make symlinks as follow :

run the following commands :

### For libEGL:

`ls /usr/lib/x86_64-linux-gnu | grep -i libegl`
--> find the file name to do the symlink

In my case:

`sudo rm /usr/lib/x86_64-linux-gnu/libEGL.so`

`sudo ln -s /usr/lib/x86_64-linux-gnu/libEGL.so.1.1.0 /usr/lib/x86_64-linux-gnu/libEGL.so`

### For libGL:

`ls /usr/lib/x86_64-linux-gnu | grep -i libgl`
--> find the file name to do the symlink

In my case:

`sudo rm /usr/lib/x86_64-linux-gnu/libGL.so`

`sudo ln -s /usr/lib/x86_64-linux-gnu/libEGL.so.1.1.0 /usr/lib/x86_64-linux-gnu/libGL.so`
 

***

- **/usr/include/pcl-1.7/pcl/point_cloud.h:586:100 : error: template-id ‘getMapping<PointT>’ used as a declarator friend boost::shared_ptr<MsgFieldMap>& detail::getMaping<PointT>(pcl::PointCloud<PointT> &p);**

  **usr/include/pcl-1.7/pcl/point_cloud.h:586: 100 : error:  ‘GetMapping’ is neither fucntion nor member function; cannot be declared friend cciplus: error: expected ‘;’at the end of member declaration**

  **usr/include/pcl-1.7/pcl/point_cloud.h:586: 111:  error: expected ‘)’before ‘&’ token**

This error seems to be linked with the following error : 

- **Cmake error at ndt_gpu_generated_Registration.cu.o.cmake:266 (message):**

  **Error generating file /home/adeye/AD-EYE_Core/Autoware_Private_Fork/ros/build/computing/perception/localization/lib/ndt_gpu/CmakeFiles/ndt_gpu.dir/src/./ndt_gpu_generated _Registration.cu.o computing/perception/localization/lib/ndt_gpu/CmakeFiles/ndt_gpu.dir/build.make:84 : recipe for target ‘computing/perception/localization/lib/ndt_gpu/CmakeFiles/ndt_gpu.dir/src/./ndt_gpu_generated**

  **_Registration.cu.o’ failed**

  **make[2]: \*\*\***

  **[omputing/perception/localization/lib/ndt_gpu/CmakeFiles/ndt_gpu.dir/src/./ndt_gpu_generated**

  **_Registration.cu.o] error 1**

  **make[2]: \*\*\***

  **Waiting for unfinished jobs...**

Those 2 errors crashed the installation at ~70% w/ the following fatal error : make -j32 -i32 failed 
The Cmake error log mentionned a pthread_create undefined
All of those errors pointed to files related (in part) to CUDA, and some research on the internet 
confirmed that  CUDA 10.1 wasn’t a good fit with Autoware. A downgrade to CUDA 10.0 fixed 
those 2 errors and the installation of Autoware was completed without any pb.
CCL : CUDA Version should be : Adapted to the GPU and be below 10.1 for this particular version 
of Autoware 

___
<ins>
Change-Starting-Position-and-Goal.md
</ins>


## On Simulation Computer (Windows)

### To change starting point:

Open PreScan GUI and open a PreScan simulation world (for example: W01_BASE_Map --> Simulation --> W01_BASE_Map.pex)

<p align="center">
</p>

To change starting point, drag and drop the main car at the desired position.

<p align="center">
</p>


### To change the goal

Open the Simulink model and double click on the ego vehicle.

<p align="center">
</p>

Change Coordinates of the inputs to the `ROS Send Goal` block.

<p align="center">
</p>

To get the quaternions, check the following [website](https://quaternions.online/). On PreScan GUI, the x axis is to the right, the y axis is up and the z axis is coming out of the screen. To set the car's orientation only the Euler angle around z has should be non zero.

<p align="center">
</p>





___
<ins>
Cloning-the-VM.md
</ins>


## Copying the VM

To restore a virtual machine the content of the hard drive usually named `w10.qcow2` must be copied to `/var/lib/libvirt/images`.

`virtio-win-0.1.141.iso` needs to be placed in `/home/adeye/Downloads`.

The xml definition of the machine can then be imported using `virsh`.
Once virsh started use `define VM.xml` which will create a new VM as sefined in `VM.xml`.


Make sure that the CPU configuration is good and that the connection with the host and with the internet is working properly.


## Connection issues

Cleaning the iptables rules of the host that can cause issue for communicating between host and guest:
```
sudo iptables -P INPUT ACCEPT
sudo iptables -P FORWARD ACCEPT
sudo iptables -P OUTPUT ACCEPT
sudo iptables -t nat -F
sudo iptables -t mangle -F
sudo iptables -F
sudo iptables -X
```


To restore iptables:
```
sudo iptables-restore < save_iptables
```

To save iptables:
```
iptables-save > save_iptables
```

source: https://www.thomas-krenn.com/en/wiki/Saving_Iptables_Firewall_Rules_Permanently

___
<ins>
Code-Documentation.md
</ins>


## Documentating the code

The documentation tool used is doxygen.

#### C++ code

To document the source files tags need to be used in the comments

```
   /*!
    * \brief
    * \param
    * \return
    * \details 
    * \todo
   */
```

A class or function should always contain at least the tags **brief**, **param** and **return** (if the function is not a void).

#### Python Code

Refer to this link: https://www.doxygen.nl/manual/docblocks.html#pythonblocks
As for C++, a class or function should always contain at least the tags **brief**, **param** and **return**.


## Generating the documentation

To generate the documenttion navigate to `AD-EYE_Core/Documentation` and run the command `doxygen Doxyfile`.

A folder called `html` should appear. Open `index.html` to see the documentation.

## Setting up your environment
To install doxygen follow instructions on: https://www.doxygen.nl/manual/install.html

The following dependencies might be needed:
```
sudo apt-get install flex
sudo apt-get install bison
```

The variable `SOURCE_BROWSER` allows to show the line number and file where the elements are define if set to `YES`.





## References

    -   https://www.doxygen.nl/manual/docblocks.html#pythonblocks
    -   https://realpython.com/documenting-python-code/
    -   https://github.com/Feneric/doxypypy
    -   https://www.doxygen.nl/manual/install.html
    -   https://numpydoc.readthedocs.io/en/latest/format.html
    -   https://www.youtube.com/watch?v=YxmdCxX9dMk
    -   https://www.youtube.com/watch?v=TtRn3HsOm1s


___
<ins>
Computers'-remote-access.md
</ins>



## Booking rules

Prior to any usage please book the computer on: https://www.clustermarket.com/

When committing on the computer make sure to have updated the git config with your own name and email adress and use a generated token.


## Loging IDs:

|  Computer name | Operating system  | Teamviewer ID  |
|---|---|---|
| adeye02w  | Windows  | Teamviewer ID: 417498483 |
| adeye05  |  Ubuntu | Teamviewer ID: 1377374373 |
|   | Windows (virtual machine)  | Windows remote desktop IP: 130.237.59.134 |
| adeye06  | Ubuntu  | Teamviewer ID: 1582648652 |
|   | Windows (virtual machine)  | Teamviewer ID: 1798595751 |
| adeyelaptop  | Ubuntu  | Teamviewer ID: 556996451 |
| adeye07  | Ubuntu  | Teamviewer ID: 656211214 |
|   | Windows (virtual machine)  | Windows remote desktop IP: 130.237.59.222 |
| adeye08  | Ubuntu  | Teamviewer ID: 658506035 |
|   | Windows (virtual machine)  | Windows remote desktop IP: 130.237.59.235 |

- password: adeyeTeam
- user password: adeye

## Setup

#### Windows remote desktop
To connect to the computer using remote desktop protocol you must be on KTH network. If working remotely, you an use KTH VPN to access KTH network and then use remote desktop.

#### VNC
To use VNC or Windows Remote desktop you need to be connected to the KTH network. This can be done from anywhere using KTH VPN.

## Known issues
Sometimes the connection to the virtual machine is not possible. In that case try to restart it using the Ubuntu host. If, after reboot, it is still impossible to connect contact Maxime.

___
<ins>
Configure-PC-name-and-user-account.md
</ins>


# Change computer name

To avoid having issues with loosing sudo access to display respect the following step to modify the computer name in Ubuntu 16.04.

First, edit the hostname by typing the following command in the terminal:
``sudo gedit /etc/hosts``. It will prompt you to enter the password.
(The name to be change should be on the second line)

Then, edit the hostname by typing the following command in the terminal :
 ``sudo gedit /etc/hostname ``


Finally change the computer name clicking in the top right  corner and on _About This Computer_.

### If there is an issue with sudo and graphical applications

The error:

    Failed to connect to Mir: Failed to connect to server socket: No such file or directory
    Unable to init server: Could not connect: Connection refused
    Error: cannot open display: :0

can be solved by the command ``xhost +``. Be aware that there might be an issue with the hostname that led to this issue (check the previous step to change the computer name).


# Make a new user in Ubunutu

Creating a new user can be achieved through the GUI. Press the super key and look for user accounts.


Click unlock and add an administrator account. Put a password by clicking on _account disabled_. Ubuntu might want an elaborate password. It can later be changed using the command ``sudo passwd adeye``.


***
##### Next step: [Install ROS Kinetic](Install-ROS-Kinetic)<br/>Back to the overview: [Installation](Installation)

___
<ins>
Conventions.md
</ins>


In order to have a coherent codebase despite a large number of people working on the project, the conventions presented on this page need to be followed.


## Coding conventions

| Language | link |
| -- | -- |
| C++ | http://wiki.ros.org/CppStyleGuide |
| Python | http://wiki.ros.org/PyStyleGuide |
| Javascript | http://wiki.ros.org/JavaScriptStyleGuide |


Naming checklist:
* file names
* variable names
* class names
* function names

To generate documentation for the code the comments should follow the guidelines under the section **Documenting the code** [here](Code-Documentation).


## Folder conventions

### Experiments folders
For experiments everything should be in `AD-EYE_Core/AD-EYE/Experiments` as in the following example.
The two important points are the **folder naming and structure** and the **Prescan experiment names**.

```bash
W01_Base_Map
├── Mapping
│   ├── W01_Base_Map_cs_hws.mat
│   ├── W01_Base_Map_cs.slx
│   ├── W01_Base_Map_cs.slxc
│   └── W01_Base_Map.pex
├── Pointcloud_Files
│   ├── pcd10220632.pcd
│   ├── pcd10225742.pcd
├── Simulation
│   ├── W01_Base_Map_cs_hws.mat
│   ├── W01_Base_Map_cs.slx
│   ├── W01_Base_Map_cs.slxc
│   └── W01_Base_Map.pex
└── Vector_Map_Files
    ├── dtlane.csv
    ├── lane.csv
    ├── line.csv
    ├── node.csv
    ├── point.csv
    ├── roadedge.csv
    ├── signaldata.csv
    ├── stopline.csv
    ├── vector.csv
    └── whiteline.csv
```


___
<ins>
Create-a-point-cloud-map.md
</ins>


# PreScan GUI

The process of creating a point cloud map is done in Simulink on windows computer, without using ROS on Ubuntu. We will make the ego vehicle follow a predefined trajectory for the mapping, thus not needing the autonomous driving intelligence and ROS.

To create a point cloud map, open the respective world pex file from the within PreScan (eg:`C:\Users\adeye\AD-EYE_Core\AD-EYE\Experiments\W06_Tiny_Town\Simulation\W06_Tiny_Town.pex`) select the option `save experiment as` and leave the options for name and location as is.
A folder will be created in the respective world folder (eg:`C:\Users\adeye\AD-EYE_Core\AD-EYE\Experiments\W06_Tiny_Town`) with the same name as (eg:`W06_Tiny_Town`).
Then remove the existing mapping folder and rename the newly created folder(W06_Tiny_Town) as mapping folder.

The mapping world must identical to its simulation counterpart without the mobile actor (cars, truck, humans...).
Open it in PreScan and remove all the moving actors (this can be done by selecting them in the experiment components list under the actors category and pressing the delete key).

Under the actors look for the ego vehicle (Eg: In this case BMW_X5_SUV_1). In the sensor section, remove all the sensors but the Pointcloud ones. 


The Pointcloud sensors must have their output modes set to **WorldPosition**. To do this right click on the PointCloud sensor and open the object configuration. 

<p align="center">
</p>
The following windows should appear and the World position mode can be selected in the Basic tab:

<p align="center">
</p>

Click ok and make sure that in the property editor on the right side the field Angle is set to False as in the following picture.

<p align="center">
</p>



The vehicles should follows a path along which it will save measurements as shown in the following picture:

<p align="center">
</p>

The path should be cover as much of the map as possible. Overlaps are not an issue but unnecessarily make the point cloud map bigger. The frequency of the simulation and the speed of the ego vehicle should be set so that there is roughly one measurement each 5 meters (the easiest way to do so is to set the speed profile to constant at 5m/s and the frame rate of the sensors to 1Hz).


# Simulink

In Simulink, the output of the sensors has to be connected with the point cloud map creator block as seen is the next image. The block assumes that four sensors are being used to map.
Make sure to set the end of the simulation in Simulink according to the time required to drive the path in PreScan.


<p align="center">
</p>

The pcd files will be saved in the experiment directory.

Make sure that the pcd files are not containing only zero. This issue can happen if the property angles of the Pointcloud sensor is set to True in PreScan while the output mode is set to World Position. If that happens change the output mode to Range and back to World position through the oject configuration window (not the property editor!)



___
<ins>
Create-a-vector-map.md
</ins>


## Execution

Modify the variable **PEX_FILE_LOCATION** in the file **main.py** in `AD-EYE_Core/Pex_Data_Extraction/pex2csv` to add the path to the pex file that should be transformed into a vector map.
Set the variable **OnlyVisualisation** on **False**.

```
cd ~/AD-EYE_Core/Pex_Data_Extraction/pex2csv
python3 main.py
```

A window should pop up and show the generated map. Check that the map is coherent. If not, there might be some vector mapping rules that were not respected (see this [page](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/VectorMapper-Rules)).

If everything is good, the vector maps files are in `AD-EYE_Core/Pex_Data_Extraction/pex2csv/csv` and should be moved to `/AD-EYE_Core/AD-EYE/Experiments/name_of_the_world/Vector_Map_Files`.

## Visualisation of an existing vector map 

Modify the variable **VECTORMAP_FILES_FOLDER** in the file **main.py** in `AD-EYE_Core/Pex_Data_Extraction/pex2csv` to add the path to the folder where the vector map you want to visualized is stored.
Set the variable **OnlyVisualisation** on **True**.

```
cd ~/AD-EYE_Core/Pex_Data_Extraction/pex2csv
python3 main.py
```

## Documentation (optional)
Run the following commands to generate the documentation:

```
cd ~/AD-EYE_Core/Pex_Data_Extraction/doc
make html
```

The documentation is saved in `~/Pex_Data_Extraction/doc/_build`.

___
<ins>
Create-map-from-OpenStreetMap.md
</ins>


# Retrieve 3D shape of buildings

In order to get real world data, we use OpenStreetMap.

There are some tools that can extract 3D building data from OpenStreetMap.
For example here, using https://cadmapper.com/pro/home


_Make sure that the include 3D buildings option (bottom left) in the screenshot is
selected._

Then, the model can be imported into [Sketchup](https://www.sketchup.com),
and exported as `dae`.

We end up here with a `.dae` file.

# Retrieve the road network definition

Here again, we use OpenStreetMap. The extraction can be done directly through the
[OpenStreetMap](https://www.openstreetmap.org) website.

There is an **Export** option on the top bar that allows you to select an area,
then export it into a `.osm` file


We end up here with an `.osm` file.

_Note : If possible, doing both extractions (building shape and road networks) at the same
time with the same tool can be better and may avoid the placement step.
(Not tested)_

# Create the Prescan Experiment

## Files needed :

After previous steps, you should have the following

* A `.dae` file : \
The `.dae` file contains the 3D shapes of the buildings. It has to be imported in Prescan as a _"User Library Element"_. (Explained after)

* At least one `.osm` file : \
You can use multiple `.osm` files if they come from the same area (e.g. if you want
to add some missing roads afterwards).

## Import the 3D building shapes as a UL Element

In a Prescan experiment, you can use "User Library Elements". They are created
by importing a 3D model file (like the `.dae` one). \
A UL Element is created only locally on the computer, so if the experiment
is opened on another computer, it will have to be created again
(with the same name and in the same folder. _See after_).

To create a UL Element, go to \
`Tools` -> `User Library Elements Wizard...` \
Then, add a new folder if you don't have any and click on `New Element`.


Then, you can leave everything as default, you just need to specify a name
(on step 2) and the `.dae` file on step 3.

The new UL Element can be drag and dropped like every other elements in the
Prescan Library.

## Import the road network from OpenStreetMap

Importing `.osm` files is possible with Prescan (just with `File` -> `Import` ->
`OpenStreeMap...` and select your file).

However, the roads which are produced will be full of errors. So, here, the painfull part begins...

### Tips

* Prescan creates lot of _flex roads_ but uses too much definition points, lots of them can be removed.
* Also, sometimes crosses ends are too short and it produce errors. It can be solved just by increasing it a little bit. \
(Right click on one end, next to the connection point, `Edit road end...`, then
increase the `Side road length` value)
* When you edit the road network be careful to not move big parts of the map (pay
attention if you change orientation of a road that you didn't disconnected before).
* Sometimes, you cannot edit a flex road directly, you have to disconnect one end
first.

Lots of modifications has to be done patiently, good luck !

# Finally

When your road network is consistent and doesn't have errors anymore, it is time to
put the building shapes in place. You have to try to find the best place and
orientation for the model (build the map and watch the top view on the 3D viewer). \
Then, you can adjust the roads so it fits perfectly (sometimes, previous
modifications may have made the roads not accurate with the real path).


___
<ins>
Creating-an-OpenSCENARIO-file-with-Variations.md
</ins>


OpenSCENARIO is a standard format to describe dynamic content in driving situations.
 
A description of the format can be found here: [ASAM OpenSCENARIO user guide](https://releases.asam.net/OpenSCENARIO/1.0.0/ASAM_OpenSCENARIO_BS-1-2_User-Guide_V1-0-0.html).

## Step by step description

* Create or Reuse and OpenSCENARIO file (.xosc) and change the name of the actors accordingly to the actors in the Prescan map. 

* Change the name of the ego vehicle to 'Ego'.

* Change the initial positions of the actors.


* Change the weather conditions.


* Change the movement functions (step, sinusoidal, linear) and/or conditions (Distance, AfterTermination,TimeHeadWay).


* Add an array to the parameter you want in the form [x,y,z]. x is the first value of the array, z the end, y the step value.

* Save the file in AD-EYE/OpenSCENARIO/OpenSCENARIO_experiments with the same name as the Prescan map.

You can get additional information about how to change a scenario here : https://www.asam.net/index.php?eID=dumpFile&t=f&f=3496&token=df4fdaf41a8463e585495001cc3db3298b57d426#_scenario_creation 


## Values impacting the test automation parameters

Some parameters can be specified in the OpenScenario file but will only generate Excel table that are configuration of the test automation (stored in `AD-EYE/TA/Configurations`). Refer to `ExperimentA.xosc` in `AD-EYE/OpenSCENARIO/OpenSCENARIO_experiments` for an example.

| Parameter | Representation |
| -- | -- |
| speed | {start,step,end} |
| rain intensity | {value;value,...} |
| reflectivity | {start,step,end} |


___
<ins>
Creating-map-for-OpenSCENARIO.md
</ins>


# Create map in Prescan

* Create the map in Prescan that you want to use with the actors you want. Add cameras to the actors to 
let them be visible in Simulink (see Wiki -> Execution-> Run a simulation ).

* Save the Prescan map in AD-EYE/Experiments and rename the main folder 'Simulation'.

* Open the simulink (.slx) file. Make sure that the name of the cameras of the ego vehicle are called CameraSensor_1_CM_Demux and CameraSensor_2_CM_Demux.

* Change the ROS Message length accordingly  (see Wiki -> Execution-> Run a simulation). To do this ROS blocks need to be in the Simulink model and active. They can be commented out afterwards.

* Change the maximum simulation time to your preference.


* Toggle on 'Save results' in DISPLAY: Color CameraSensor block in Simulink if yo prefer to save the data.


*  Save the Simulink file. 


___
<ins>
Detection.md
</ins>


# Detection diagram

_The white nodes are part of Autoware, while the blue ones are custom nodes that are included in the Adeye package._

# Camera extrinsics - Camera frame
This frame describes the position and orientation of the camera. The following rules must be considered:
* The origin of the frame should be the optical center of the camera
* +x should point to the right in the image
* +y should point down in the image
* +z should point into the plane of the image

In the current implementation, a static transformation between base_link and the camera frame have been added to the detection launcher:

`<node pkg="tf" type="static_transform_publisher" name="base_link_to_camera" args="2.0 0.0 1.32 -0.5 0.5 -0.5 0.5 base_link camera 10"/>`

---
Example of the calculation using Matlab:

    quat_frames = eul2quat([-pi()/2, pi()/2,0], "xyz");
    quat_orientation = eul2quat([-pi()/12,-pi()/12,0],"zyx");
    quat_final = quatmultiply(quat_orientation,quat_frames);

The first quaternion is the constant relation between PreScan frame and Autoware frame for the cameras. The second quaternion represents the rotation in PreScan. In this example, the camera is rotated -15 degrees in both z and y frames.

# Camera intrinsics - CameraInfo message

# Nodes description
## /camera_info_publisher
Publish the camera intrinsics.

## /vision_ssd_detect
Reads image data from cameras, and provides image-based object detection capabilities.

## /lidar_euclidean_cluster_detect
Reads point cloud data from 3D laser scanners, and provides LiDAR-based object detection capabilities.

## /range_vision_fusion
Combines the results from lidar_detector and image_tracker. The class information identified by image_detector is added to the clusters of point cloud detected by lidar_detector. (Check range_vision_fusion/README, source 2)

## /imm_ukf_pda_track
Tracks the motion of objects detected and identified by the above packages.

## /tracked_objects_adapter
Adapts the message containing the information about the tracked objects to the requirements of the open planner. Adds 1 to the id of every tracked object to be sure that it is not considered part of the own car and transform the coordinates to the global frame.

# Source
[1]https://github.com/CPFL/Autoware/wiki/Overview

[2]https://github.com/CPFL/Autoware/blob/master/ros/src/computing/perception/detection/fusion_tools/packages/range_vision_fusion/README.md

___
<ins>
Editing-the-Wiki.md
</ins>




Refer to this page for information about formatting: https://gist.github.com/jerblack/10231747

## Adding picture to the wiki

The wiki is a repository you can clone it using `git clone https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core.wiki.git`.

**Do not clone it inside the main repository**

___
<ins>
Error_1_VcPP.md
</ins>


Issue Seems to be related to conflicting python installations
Workaround: 
Open command line, 
right way: remove the conflicting python installation from path
easy way: run the following command: set PATH=""
cd to your PreScan directory
open prescanstart.exe from the same terminal

___
<ins>
Extract-GPS-data-from-car-data.md
</ins>


On the folder downloads, there is a folder name gnss. Enter to this folder. 

On the Matlab code name: extract_GPS_data, change the variable name 'Path_to_file' and enter the path to file pose.txt in the forlder gnss of the data base. 
`Path_to_file='C:\Users\adeye\Desktop\rec1\data\AutoDrive\recording\2019_9_10\rec1\gnss\pose.txt';`

After run the Matlab code. You finally have on the variable cart_data`x,y and z cartesian coordonates of all points on the file.
Cart_data is a matrix. The first colomn is x coordonate, the second y coordonate and the third z coordonate. One line correspond to catesian coordonate of one point. 

___
<ins>
Extraction-of-3d-models-from-Cities-Skylines-game-and-incorporation-in-PreScan.md
</ins>


# Summary

* [Extraction 3D models](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Extraction-of-3d-models-from-Cities-Skylines-game-and-incorporation-in-PreScan#extracting-3d-models)
  * [Directly from Cities: Skylines game](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Extraction-of-3d-models-from-Cities-Skylines-game-and-incorporation-in-PreScan#directly-from-cities-skylines-game)
  * [With Asset Studio](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Extraction-of-3d-models-from-Cities-Skylines-game-and-incorporation-in-PreScan#with-asset-studio)
  * [Adding texture in Blender](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Extraction-of-3d-models-from-Cities-Skylines-game-and-incorporation-in-PreScan#adding-textures-in-blender)
* [Importing in PreScan ](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Extraction-of-3d-models-from-Cities-Skylines-game-and-incorporation-in-PreScan#importing-on-prescan)
  * [Model Preparation Tool](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Extraction-of-3d-models-from-Cities-Skylines-game-and-incorporation-in-PreScan#with-the-model-preparation-tool)
  * [With User Library Elements Wizards (recommended)](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Extraction-of-3d-models-from-Cities-Skylines-game-and-incorporation-in-PreScan#with-user-library-elements-wizards)


# Extracting 3D models

## Directly from Cities: Skylines game

* Open the game.
* About **ModTools**: For all information and for installation you can visit here → https://steamcommunity.com/sharedfiles/filedetails/?id=450877484. It is an in-game tool that we use here to extract 3D models and textures.
* Make sure ModTools is installed and enabled.


* Then load the map, click on a building (or a vehicule) and click on **Dump Assets**.

The 3D object will be dumped in this directory. The object's format is **Wavefront (.obj)**.


Notes:

* Sometimes the texture's colors you see in-game won't be the same as the dumped one.
* Sometimes the .obj is broken and can not be imported in Blender (even though the .obj can be opened in 3D viewer of Windows).

## With Asset Studio
This solution works for every Unity games. You have to download Asset Studio.
https://github.com/Perfare/AssetStudio/releases  

* Once downloaded, go to File → Load Folder →  Go to this directory : 
C:\Program Files (x86)\Steam\steamapps\common\Cities_Skylines
And then load the folder called Cities_Data.

* The file downloaded, go to assets, you can vizualize the 3D objects (In “mesh” category), choose one, _right click_ on it and choose **“Go to scene hierarchy “**.

* Now you can tick all the cases related with this object, they have almost the same name (in order to import also the textures, but often there will be only one to tick).


* And then Model → Export selected objects (split).

The export format is .fbx and the textures are already applied so the 3D model is ready to be imported in PreScan. If it is not the case, you will have to put the textures manually.

# Adding textures in Blender

If you extracted the 3D model from the game directly (or it didn't work from Asset Studio), you have to put the textures manually.

* Go to File → Import → Select the format you want. With Modtools, the file will be a Wavefront (.obj). With AssetStudio, it will be **FBX (.fbx)**.


* You will often have the choice between 2 files, select the one where there is not “LOD” in its name.


* Then, go to UV Editing menu, your screen will look like this:


* On the left screen, click on “Open”, then go to the directory where your 3D object was, the textures are also at the same directory, I recommand to do a folder for each 3D model in order to not get lost.


* Select the image (like here, you will have a lot of images, it will be generally the heaviest one, in this example it is 1.3 MiB)

* **Select** the 3D model (click on it) and then push **TAB** (these step is for visualizing if the meshes is applied correctly to the image)
* Now you can go to the Shading menu.

* On the bottom screen click on **Add → Texture → Image Texture**, it will create a new node that you will have to connect like this:

* Then you have to click on the icon on the **left** of “New” to browse to the image you imported before.

**Quicker way:**

You can skip the UV editing, in our case the mesh will always be correctly applied to the texture, if you exported with Modtools. You can go directly to the Shading menu and instead of browsing the image you can directly click on “Open” and browse to the image.

* Once done you can export **the COLLADA (.dae)** format in order to import it on Prescan

# Importing on PreScan
## With the Model Preparation Tool
* Open the “Model Preparation Tool”.
* Go to File → New.

* Import the file (the file must be in COLLADA (.dae) format).

* On the right, click on “Canvas Data”, you have to fill the editor data : 
Enter a category, the main tab, the subtab, the model name (very important, it is the name that will appear on PreScan) and a description.

* Finally, you **have to** save your work here **C:\Users\Public\Documents\Prescan\GenericModels** or here **C:\Users\adeye\AD-EYE_Core\Prescan_models** (If PreScan path was modified)
It is recommanded to do the following structure folder.


Note: Once the model saved, PreScan has to be launched again to take into account the new models.

## With User Library Elements Wizards
* This is a most straightforward method to add 3D models.
* Open PreScan → Tools → User Library Elements Wizards a window will open. From there, folders can be added or removed. When a a folder is selected, an element can be added to it.
 

* Then, browse to the 3D model and click next to every step, unless some modifications is needed.







___
<ins>
Fault-Injection.md
</ins>


## Sensor disturbances

The fault injection under the form of sensor disturbances takes place in the Simulink model.
The blocks that have a light blue color perform this task. They have a `On/Off` input (or `On/Random/Rain` for the Lidars).

<p>
</p>

This input is connected to a `ROS Listen Fault Injection` block that allows to control the disturbances from ROS. The input to the `ROS Listen Fault Injection` is the default value that will be overridden if a message is received on the fault injection topics.

<p>
</p>

For Test Automation, to control disturbances, this default value needs to be set by the Test Automation and no message should be sent on the fault injection topics.


| Sensor | Fault Injection Topic | Values |
|---|---|---|
| Lidar 1 | `/fault_injection/lidar1` | 0: off, 1: random, 2: rain |
| Lidar 2 | `/fault_injection/lidar2` | 0: off, 1: random, 2: rain |
| Lidar 3 | `/fault_injection/lidar3` | 0: off, 1: random, 2: rain |
| Lidar 4 | `/fault_injection/lidar4` | 0: off, 1: random, 2: rain |
| GNSS | `/fault_injection/gnss` | 0: off, 1: gaussian |
| Camera 1 | `/fault_injection/camera1` | 0: off, 1: black patch |
| Camera 2 | `/fault_injection/camera2` | 0: off, 1: black patch |
| TL camera | `/fault_injection/tl_camera` | 0: off, 1: black patch |
| Radar | `/fault_injection/radar` | 0: off, 1: on |

## Killing nodes

___
<ins>
Files-Walkthrough.md
</ins>


# File by File Walkthrough of the VectorMapper

## Utils.py

•	**Circle_from_p1p2r(p1,p2,r)**

Give the position of the center of the circle going through P1 and P2 with a radius equal to r


•	**Radius_of_circle(p1,p2,angle)**

Give the radius of a circle that goes thought P1and P2 with the angle between P1Center and P2Center being equal to the angle


•	**Dist(p1,p2)**

Return the distance between P1 and P2


•	**Intersection_Lines(L1, L2)**

Find the point of intersection between two lines represented by a tab of (x,y) points (L1 and L2)
If the lines are parallel, return a middle point 

•	**Intersection_Circle(C1, C2)**

Find the point(s) of intersection between two circles represented by a tab containing the coordinate of the center of the circle and its radius


## Path.py

Define useful geometry in order to build different available road types. So basically,
define the building block (Bend, Curve, and Straight) that will be used to define every RT (Roundabout, Straight Road and so on)
In order to do that, the first class define is an iterable class which will define the actual path (with points!) of the object that will be defined later

* Path 

>Define the actual path object which is iterable
 
-_Init_

-_Next_

>Those two define the iterable class

-_Getstart/Getend_

>Provide the start/end point of the path (the eval function used in those functions are defined for each path type cf 3 next classes)

* Bend(Path)

Define a path which is a part of a circle 

-_Init_

>x0, y0: Starting Coordinate of the Bend Path

>A0: Global heading of the ST point 

>da: Heading at the endpoint relative to the curve heading

>r: distance of the curve from the center of the circle used to rep the curve

>Path.init(self, 1/r, np.ad(da)) =>  init the path with the right values 

-_Eval(t)_

>Return the coordinate of the point at t 

* Curve(Path)

Define a path which is represented by a Bezier Curve

-_Init_

>xs, ys: Tab of 4 points that define the Bezier curve

>Offset: The offset allow to offset the curve according to your liking (similar to the b in ax+b) 

>c: Points defining the curve itself

>Path.init(self, 1/len( c ), 1) =>  init the path with the right values 

-_Dpdt(t)_

>Calculate the next iteration

-_eval(t)_

>Return the coord of the point at t

* Straight(Path)

Define a path which is represented by a Straight line

-_Init_

>x0, y0: Starting Coordinate of the Bend Path

>h: Global Heading of the road

>Path.init(self, 1, 0),l =>  init the path with the right values 

-_eval(t)_

>Return the coord of the point at t


## Road.py

Define all the road type (RT) that made the simulation (Straight Road, Bend road, X crossing and so on) using the geometry define in path.py
Here how this module shapes up: First we define a class name Road. We do this because every RT has some things in common (such as a centerline, lanes, speed limits, edges and so on)
Then using this class, we build each RT as a class that uses the Road class as an object and define the rest of things that are unique to the specific RT (For instance, for Roundabout, you’ll see the mention of exit lanes)

* Road

So just like class Path, this class define an object road that will be used by each RT class

-Init 

>ID: String that ref the RT (those ID are defined by prescan, cf List of ID)

>c: Tab of point OR Path Object that defines the centerline of the Road

>e1/e2: Tab of point OR Path Object that defines the edges of the Road

>l: Tab of lanes (so it’s basically a tab of tab of points representing the lanes of the roads)

>SpeedLimit/RefSpeed: Define the speed limit of the road and the speed at which you should go (ref speed)

-Getstart/getend  

>Give the centers point of the beginning /ending of the road

* BendRoad(Road)

This class define the RT bend road which is a turn that can be represented by a part of a circle

-_Init_ 

>ID: Give the ID of BendRoad to feed it to the init method of Road Class

>x0, y0: Starting point (STP) of the road (center of the road)

>l: Tab of lanes (so it’s basically a tab of tab of points representing the lanes of the roads)

>h: global heading of the road at the STP

>rh: Heading relative of the end of the road

>lw: lane width

>nb_of_lanes: nb of lanes in total

>nb_of_lanes_in_x_dir : nb of lanes going in the x-direction

>Init fill up e1/e2 / c / l of the Road object with the Bend class define in path.py

* CurvedRoad(Road)

This class define the RT curve road with is a road define by a Bezier curve

-_Init_ 

>ID: Give the ID of BendRoad to feed it to the init method of Road Class

>x0, y0: Starting point (STP) of the road (center of the road)

>l: Tab of lanes (so it’s basically a tab of tab of points representing the lanes of the roads)

>h: global heading of the road at the STP

>rh: Heading relative of the end of the road

>lw: lane width

> nb_of_lanes: nb of lanes in total

>nb_of_lanes_in_x_dir : nb of lanes going in the x-direction

>cp1: Represent the distance between the first control point (P1) to the STP w/ an angle between those two points of h 

>cp2: Represent the distance between the snd control point (P2) to the STP w/ an angle between those two points of rh 

>dx/dy : offset endpoint / STP

* StraightRoad(Road)

This class defines the RT StraightRoad which is a ... Straight road!

-_Init_ 

>ID: Give the ID of StraightRoad to feed it to the init method of Road Class

>x0,y0: Starting point (STP) of the road (center of the road)

>l: Tab of lanes (so it’s basically a tab of tab of points representing the lanes of the roads)

>h: global heading of the road at the STP

>lw: lane width

>nb_of_lanes: nb of lanes in total

>nb_of_lanes_in_x_dir : nb of lanes going in the x-direction

>Init fill up e1/e2 / c / l of the Road object with the Bend class define in path.py

* AdapterRoad(Road)

This class define the RT AdapterRoad which is a road use to add/remove a lane

-_Init_ 

>ID: Give the ID of StraightRoad to feed it to the init method of Road Class

>x0,y0: Starting point (STP) of the road (center of the road)

>l: Tab of lanes (so it’s basically a tab of tab of points representing the lanes of the roads)

>h: global heading of the road at the STP

>lw: lane width

>nb_of_lanes: nb of lanes in total

>nb_of_lanes_in_x_dir: nb of lanes going in the x-direction

>Init fill up e1/e2 / c / l of the Road object with the Bend class define in path.py

## Parse.py

The Parse module takes everything useful that define the Road network created in Prescan, and fill up two lists: a list called Road, which contains everything related to roads that compose the Road Network, and a list called StaticalObject that contains only information related to traffic light, at the time of writing. Those two lists are filled up using two function called get_staticalobject and get_roads

Let's first study get_roads
get_roas call others function get_X with X being a Road Type: Those get_X functions are the one that goe and take the relevant information concerning the road being added to the road list that is in the road network. Most Road type share parameters in common, such as General Heading of the Road, number of lanes, speed limit of the road and so on. So for most road type, the get_X has no notable feature. But for some, such as Roundabout, X and Y crossing, and Straight Road, some feature should be discussed further. 

### Roundabout 

For Roundabout, in addition to all the basic things, you'll find for every Road type, you have the heading and number of lanes for each crosssection. Moreover, you'll find that the parse also outputs a list called TabPointCon, which basically gives out the middle point of each crosssection's beginning.

### X/Y Crossing

Much like Roundabout, you'll find that the get_X/Ycrossing function return heading and the number of lanes per crosssection. But you'll also find that the length of each crosssection is outputted as well:  This lead to the final difference: stop lines for each crosssection are directly calculated here, in a way that supports multilane stop line. This means that if your X crossing, for instance, has 3 lanes with are concerned by the stop line, only one stop line will be created, and that stop line will be created across the 3 lanes. **So for X/Y crossing, you don't have the usual one lane = one stop line**

### Straight Road

The only main difference with Straight Road is that multi-lane support for traffics light for attempted. You'll see that in the Stop line tab, the last int of the tab is not 1 but the number of lane on the opposite of x-direction. 

## Preproc.py

The Preproc Module has 2 main classes: The **RoadProcessor** and the **StaticalObjectProcessor**

Those two classes work in the same way, so we'll only have a  detailed view of the RoadProcessor class.


As you can see, the RoadProccesor class has 5 Lists as variables: Road, Lane, Stopline, Edges, and Centers. 

Edges, Centers, and Lane will be filled by an object Lane, which is a class (with a confusing name) used to describe Edges, Centers and Lanes by describing those as lists of points and some other information (cf image) 

Roads is a list filled by Road define using the Road.py module: This list basically contains the Road Network we define while creating the simulated world in Prescan.

Stopline is a list of 3 points (start of the stop line, end of the stop line and middle point of the stop line) and an integer giving the number of lanes on the road on which the stopline is (usefull for traffic light) 

The road list is an input given by the parse module. All the other lists are filled by the __create_lane function, which called every __create_RoadType functions that use two functions: __get_RoadType and __add_RoadType 


## Vmap.py


___
<ins>
Frames-Description.md
</ins>


## Full frame tree (with fake localization)

</a>

## Nominal channel frames

| Frame | Description |
|-|-|
|`world`|The global frame of reference|
|`map`|A global used for the vector map and the pint cloud map.|
|`mobility`|This frame is currently unused.|
|`gps`|This frame is the one of the GNSS sensor.|
|`base_link`|Car's frame positioned at the centerpoint between the two back wheels.|
|`radar`|Radar sensor frame.|
|`velodyne`|Lidar sensor frame.|
|`camera_1`|Camera 1 sensor frame.|
|`camera_2`|Camera 2 sensor frame.|
|`tl_camera`|Traffic light camera sensor frame.|

### With NDT matching
Whith `ndt_matching` localization the `base_link` frame is connected to the `map` frame by the `/ndt_matching` node.
</a>


### With Fake Localization
Whith `fake localization` the `base_link` frame is connected to the `gps` frame by the `/gps_to_base_link` node defined in the `my_fake_localization.launch` file.
</a>

## Safety channel frames

The safety channel defines two frames descried in the table below.

| Frame | Description |
|-|-|
|`SSMP_map`|A global frame used for safety channel grid map.|
|`SSMP_base_link`|The car frame according the the safety channel.|

</a>

___
<ins>
Function-Walkthrough.md
</ins>


* **OpenScenarioMod.m:** Creates multiple .xosc files when a [x,y,z] (x is the first value of the array, z the end, y the step value.) object is detected. Then creates multiple .xosc files based on this array. _Inputs:_ name_experiment (name of the original .xosc file).  _Outputs:_ listOfNames (array with the names of the created .xosc files).

* **API_main.m:** Main function which calls the other function to create the OpenSCENARIO dynamics. _Inputs:_ name_ego (the name of the ego vehicle in Prescan), name_experiment (name of the Prescan experiment) and name_experiment_template (name .xosc file).  _Outputs:_ -.

* **xml2struct.m:** Function which creates a structure from a XML type file. _Inputs:_ XML file. _Outputs:_ structure array.

* **struct2xml.m:** Function which creates a XML type file from a structure array. _Inputs:_ structure array. _Outputs:_ XML file.

* **slblocks.m:** Function to make a library visible in the Simulink Library Browser. _Inputs:_ -. _Outputs:_ -.

* **delete_files.m:** Function which deletes old files which do not have the OpenSCENARIO changes in them. _Inputs:_ folder_name (the name of newly created folder), name_experiment (name of the Prescan experiment).  _Outputs:_ -.

* **initialize_actors.m:** Function which calls parameter_sweep_initalPositions.m based on the object type. _Inputs:_ models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file), Struct_pex (structure made from .pex file of the Prescan experiment). _Outputs:_ Struct_OpenSCENARIO, Struct_pex , models.

* **parameter_sweep_initalPositions.m:** Function which changed the initial positions of the actors in the .pex file. _Inputs:_ Struct_OpenSCENARIO (structure made from .xosc file), Struct_pex (structure made from .pex file of the Prescan experiment), k (value dependent on the object type in Prescan), i (for loop index) . _Outputs:_ Struct_pex (structure made from .pex file of the Prescan experiment). 

* **parameter_sweep_vehicle.m:** Function which changes vehicle parameters **(not used).** 

* **parameter_sweep_pedestrian.m:** Function which changes pedestrian parameters **(not used).**

* **parameter_sweep_bicycle.m:** Function which changes bicycle parameters **(not used).** 

* **weather_conditions.m:** Function which changes the the weather conditions of the Prescan experiment. _Inputs:_ models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file), Struct_pex (structure made from .pex file of the Prescan experiment). _Outputs:_ Struct_pex , models.

* **trajectory_declaring.m:** Function which creates a variable which contains all the trajectory information. _Inputs:_ models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file).  _Outputs:_ trajectory_variable (variable containing trajectory information).

* **initial_velocity_declaring.m:** Function which creates a variable which contains all the initial velocity information. _Inputs:_ models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file).  _Outputs:_ Velocity_variable (variable containing initial velocity information).

* **trajectory_counter.m:** Function which creates two variable which contain the number of lateral and longitudinal trajectories. _Inputs:_ models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file), trajectory_variable (variable containing trajectory information).  _Outputs:_ Lateral_events (number of lateral trajectories), Longitudinal_event (number of longitudinal trajectories). 

* **simulink_ego.m:** Function which adds the main ROS blocks to the ego vehicle in Simulink from the ROS_lib library, it also adjusts the constant R (rainfall rate, see Prescan manual p. 497). _Inputs:_ name_simulink (the name of the Simulink file in of the Prescan experiment), models (structure made from .pb file of the Prescan experiment), name_ego (the name of the ego vehicle in Prescan), Struct_pex (structure made from .pex file of the Prescan experiment).  _Outputs:_ -. 

* **trajectory_labels.m:** Function which adds labels to SELF_Demux in Simulink per declared actor in the .xosc file. _Inputs:_ Velocity_variable (variable containing initial velocity information), models (structure made from .pb file of the Prescan experiment), name_simulink (the name of the Simulink file in of the Prescan experiment). _Outputs:_ -. 

* **initial_velocity_dynamics.m:** Function which adds a constant velocity block in Dynamics_Empty in Simulink per declared actor in the .xosc file. _Inputs:_ name_simulink (the name of the Simulink file in of the Prescan experiment), models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file), Velocity_variable (variable containing initial velocity information). _Outputs:_ -. 

* **trajectory_dynamics.m:** Function which adds trajectories in Dynamics_Empty in Simulink per declared actor in the .xosc file. _Inputs:_ name_simulink (the name of the Simulink file in of the Prescan experiment), models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file), trajectory_variable (variable containing trajectory information), Lateral_events (number of lateral trajectories), Longitudinal_event (number of longitudinal trajectories),name_ego (the name of the ego vehicle in Prescan). _Outputs:_ -. 


___
<ins>
General-Description-VM.md
</ins>


﻿


## VectorMapper


Welcome to the VectorMapper wiki! You'll find here plenty of useful (hopefully) information about the 
vector mapping code as well as the Vector Map format itself.
Note: At the time of writing, there is not a lot of public documentation available on the vector map format
You'll have access here to every bit of knowledge the AD-Eye team discovered on its own (in a grueling process,
most of the time). But there are still some parts of the Vector Map format that are unknown. If you happen to have
knowledge about the VM format that is not in this wiki, feel free to complete it!
 
## The Format


<p align="center">
</p>


The VectorMap format defines the road network by breaking down lanes and road edges with Points, which are basically x,y,z coordinate.
In our case, those points are never more than 1 meter apart. The VectorMap format links a Node to each point. Those Nodes are then used to define what a Lane is: A Lane in the VectorMap format, is mainly defined by two Nodes, the starting Node of the Lane and the ending Node of
the Lane. You'll also find the ID of the Lane located before and after the Lane being defined, as well as the a Junction variable, an integer 
give you information on the Junction (Normal = 0, Left Branching = 1, Right Branching = 2, Left Merging = 3, Right Merging = 4, Composition = 5)
and a Span variable, which tells you the length of the Lane. Every Lanes in the Vmap format is also linked to a DTLane, 
that gives out even more information on the Lane: The Direction, and total distance travel by the car up until this Lane.

But you can define much more than Lanes using the VMap format: Roadedges for instances, are define using Lines. Lines are basically two points,
 the starting point of the Line and the ending point of the Lines, and just like Lanes, you'll also find out more information in its definition 
such as the lines before and after the Line of study.

Lines are also used to define Stop lines, which are linked to a Lane (via a variable called LinkID, which is the ID of the Lane that is linked to the Stopline,
and can be linked to a Traffic Light with the variable called TLID. If linked to a Traffic Light, TLID will be equal to one of the three ID representing a 
traffic light (cf below), and in the case of a standalone stop line, TLID would be equal to 0.

Finally, the Traffic Light is described using something called a Vector : 3 points defining the 3 lights (red, orange and green) coordinates. And just like
the stop line, a Traffic light need to be linked to a lane (which will always be the same as its own stop line)

To better understand the VectorMap format, you'll find here an example showcasing our previous explanation more visually. 


## The Code


The VectorMapper was originally coded by a group of students from ESKH using Python. Since then, two members of the Ad-Eye team
work with the code to expand its functionality: Jose MGS and Nicolas H. 

To generate the CSV file that defines your simulated road network, the first thing you need to do is to give the right path to the VectorMapper so that
it can localize the Pex file describing the simulated world created in Prescan. Then, you just need to use the main.py file in Pex Extraction Data folder.

When you do that, the first module which dives into action is the Parse module. The Parse module's job is to go and get the relevant
information in the PEX File that defines the Road Network (and the entire Simulated World) created in Prescan. Using the Road and 
the Statical Object Modules, that define each road types/statical objects that you can find in Prescan using the geometry and some mathematical functions
defined in the Path and the Utils Modules, the Parse module will output a Road list containing every Road defined with the relevant 
geometrical parameters that make the Road Network of our simulated world.

That List is then given to the PreProc Module, which will break the roads into lanes, edges and so on. Then those are fed to the last module,
the Vmap Module, that actually "translate" those lanes and edges and center lines in the VectorMap format and export all of those informations in the CSV files.

So to sum up, you give the localization of the Pex File containing the RoadNetwork you want to put under the VectorMap format, launch the Main.py and you'll get the
CSV files that define your RN in the Vector Map format, alongside a previsualization of the RN using the matplot library of Python.



## Reliance on Prescan

The vector mapper heavily relies on the way Prescan structures its pex file. Prescan updates are likely to modify the way elements of a Prescan world are defined in the pex file. As a result, the vector mapper can stop functionning properly due to a Prescan update so it is something to keep in mind while debugging the vector mapper.

If that happens, the modifications to fix the vector mapper are to be done in `parse.py` since it is the module reading the pex file.


___
<ins>
Home.md
</ins>


[AD-EYE](https://www.adeye.se/) is a platform for Automated Driving, primarily for the purposes of functional safety.




**Buidling Blocks:**
1. ROS (middleware)
2. PreScan
3. Autoware (nominal channel)

**Useful Links:**

* Box folder: [https://kth.app.box.com/folder/53895848591](https://kth.app.box.com/folder/53895848591)
* Trello: [https://trello.com/b/kBRz7fwb/ad-eye](https://trello.com/b/kBRz7fwb/ad-eye)

**Platform Capabilities:**

* [Test automation](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Run-a-test-automation-experiment) 
* [OpenSCENARIO support](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/OpenScenario) 
* Reusable scenario database
* Code re-usability
* Safety checks
* Easy configuration
* [Fault Injection](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Fault-Injection)
* [Doxygen code documentation](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Code-Documentation) 

**Contact persons:**

* Maxime Sainte Catherine: maximesc@kth.se
* Naveen Mohan: naveenm@kth.se






___
<ins>
Installation.md
</ins>



___
## Dual computer setup

#### Windows

* [Install Matlab](Install-Matlab)  
* [Install PreScan](Install-PreScan)  
* [PreScan Code Generator](PreScan-Code-Generator)

#### Linux
* [Configure PC name and user](Configure-PC-name-and-user-account)  
* [Install ROS Kinetic](Install-ROS-Kinetic)  
* [Install CUDA and ssdCaffe](Install-CUDA-and-ssdCaffe)  
* [Install Autoware and AD EYE](Install-Autoware-and-AD-EYE)  
* [Install VectorMapper](Install-VectorMapper)

___
## One Computer Setup

* [Cloning the VM](Cloning-the-VM)
* [One Computer Full Setup](One-Computer-Setup)
* [Remote Desktop on the VM](Remote-Desktop-on-the-VM)

___
## Nvidia Drive PX2

* [Install Autoware PX2](Install-Autoware-PX2)  
* [AD-EYE on PX2](AD-EYE-on-PX2)  
* [Nvidia Drive PX2 Hardware](Nvidia-Drive-PX2-Hardware)

___
<ins>
Install-Autoware-and-AD-EYE.md
</ins>


## Cloning the repository

Clone the AD-EYE repository and checkout to the dev branch

    git clone https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core.git
    cd AD-EYE_Core
    git checkout dev
    git submodule update --init --recursive

After cloning the repository you can run the script to install Autoware and its dependencies or else you can do them manually by following the steps mentioned below

## Installation by running the scripts

Modify the boolean `WITH_CUDA` in the file `Helper_Scripts/Install_AD-EYE.bash` to suit your setup.
Then run: 

    bash Helper_Scripts/Install_AD-EYE.bash

You will be prompted git username and token as the different required repositories will be cloned.

## Manual Installation

### Getting the repository

Get all the Autoware repositories

    cd autoware.ai
    ./autoware.ai.repos.run

### Install Autoware

##### System dependencies for Ubuntu 16.04 / Kinetic

    sudo apt-get update
    sudo apt-get install -y python-catkin-pkg python-rosdep ros-$ROS_DISTRO-catkin gksu
    sudo apt-get install -y python3-pip python3-colcon-common-extensions python3-setuptools python3-vcstool
    sudo apt-get install openni2-doc openni2-utils openni-doc openni-utils libopenni0 libopenni-sensor-pointclouds0 libopenni2-0 libopenni-sensor-pointclouds-dev libopenni2-dev libopenni-dev
    pip3 install -U setuptools

##### Install dependencies using rosdep

    rosdep update
    rosdep install -y --from-paths src --ignore-src --rosdistro $ROS_DISTRO

##### Compile the workspace

The compilation must be done in `AD-EYE_Core/autoware.ai`.

With CUDA support

    AUTOWARE_COMPILE_WITH_CUDA=1 colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release

Without CUDA Support

    colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release

##### Update the bashrc

    echo "source $HOME/AD-EYE_Core/autoware.ai/install/setup.bash --extend" >> ~/.bashrc
    exec bash

##### Return to AD-EYE_Core folder

    cd ..

### Install AD-EYE

##### Install AD-EYE dependencies

    sudo apt-get install ros-kinetic-costmap-2d
    sudo apt-get install ros-kinetic-navigation
    sudo apt-get install ros-kinetic-grid-map
    sudo apt-get install ros-kinetic-rosbridge-suite

##### Compile the workspace

    cd AD-EYE/ROS_Packages
    catkin_make

##### Update the bashrc

    echo "source $HOME/AD-EYE_Core/AD-EYE/ROS_Packages/devel/setup.bash --extend" >> ~/.bashrc
    exec bash

## Install OpenSSH
OpenSSH is required for Test Automation and OpenScenario.

    sudo apt install openssh-client
    sudo apt install openssh-server

Source:

https://help.ubuntu.com/lts/serverguide/openssh-server.html

---------------------------------------------------------------------------
##### Possible issue while compiling the autoware when we run the script (libGL.so)

During the process of compiling the autoware we may encounter an issue related to `libGL.so`. In that case, you need to reinstall the NVIDIA Drivers and compile again.


***
##### Next step: [Install VectorMapper](Install-VectorMapper)<br/>Back to the overview: [Installation](Installation)

___
<ins>
Install-Autoware-PX2.md
</ins>


# Updates
Ubuntu 16.04 with proposed packages 2018/10/22:

`sudo apt update`

`sudo apt upgrade`

to fix gnome-terminal set this:
`set: LC_ALL=en_US.UTF-8`


# Preparations for ros/autoware installation
## 1. Replace graphics libraries supplied by nvidia with default ones

`mkdir -p backup/usr/lib`

`sudo cp -a /usr/lib/libdrm* backup/usr/lib`

`sudo cp -a /usr/lib/libwayland-* backup/usr/lib`

`mkdir -p backup/etc/nvidia`

`sudo cp -a /etc/nvidia/nvidia_gl.conf backup/etc/nvidia`

`sudo cp -a /etc/nvidia/nvidia_egl.conf backup/etc/nvidia`

`sudo apt-get install --reinstall -y libdrm2 libdrm-dev libwayland-client0 libwayland-cursor0 libwayland-egl1-mesa libwayland-server0 libwayland-dev`

`sudo ldconfig`

## 2. Reboot
Reboot the computer

# ROS installation
`sudo sh -c 'echo "deb http://packages.ros.org/ros/ubuntu $(lsb_release -sc) main" > /etc/apt/sources.list.d/ros-latest.list'`

`sudo apt-key adv --keyserver hkp://ha.pool.sks-keyservers.net --recv-key 421C365BD9FF1F717815A3895523BAEEB01FA116`

`sudo apt-get update`

`sudo apt-get install -y build-essential cmake python-pip`

`sudo apt-get install -y checkinstall`

`sudo apt-get install -y python-rosdep python-rosinstall-generator python-wstool python-rosinstall build-essential`

`sudo apt-get install -y libavutil-ffmpeg54`

`sudo apt-get install -y libswresample-ffmpeg1`

`sudo apt-get install -y libavformat-ffmpeg56`

`sudo apt-get install -y libswscale-ffmpeg3`

`sudo apt-get install -y libssl1.0.0=1.0.2g-1ubuntu4.13`

`sudo apt-get install -y libssl-dev=1.0.2g-1ubuntu4.13`

`sudo apt-get install -y ros-kinetic-desktop-full`

`sudo apt-get install -y ros-kinetic-nmea-msgs ros-kinetic-nmea-navsat-driver ros-kinetic-sound-play ros-kinetic-jsk-visualization ros-kinetic-grid-map ros-kinetic-gps-common`

`sudo apt-get install -y ros-kinetic-controller-manager ros-kinetic-ros-control ros-kinetic-ros-controllers ros-kinetic-gazebo-ros-control ros-kinetic-joystick-drivers`

`sudo apt-get install -y libnlopt-dev freeglut3-dev qtbase5-dev libqt5opengl5-dev libssh2-1-dev libarmadillo-dev libpcap-dev gksu libgl1-mesa-dev libglew-dev`

`sudo apt-get install -y ros-kinetic-camera-info-manager-py ros-kinetic-camera-info-manager`


# Autoware Installation
`source /opt/ros/kinetic/setup.bash`

`sudo apt-get install -y openssh-server libnlopt-dev freeglut3-dev qtbase5-dev libqt5opengl5-dev libssh2-1-dev libarmadillo-dev libpcap-dev git`

`sudo apt-get install -y libnlopt-dev freeglut3-dev qt5-default libqt5opengl5-dev libssh2-1-dev libarmadillo-dev libpcap-dev libglew-dev gksu`

`sudo apt-get install -y libxmu-dev python-wxgtk3.0 python-wxgtk3.0-dev`

`sudo ln -s /usr/include/aarch64-linux-gnu/qt5 /usr/include/qt5`

`sudo ln -s /usr/local/cuda/lib64/libcudart.so /usr/lib/libcudart.so`

`cd`

`git clone https://github.com/CPFL/Autoware.git`

`cd ~/Autoware`

`git submodule update --init --recursive`

`cd ~/Autoware/ros/src`

`catkin_init_workspace`

`cd ..`

`rosdep install -y --from-paths src --ignore-src --rosdistro $ROS_DISTRO`

`./catkin_make_release -j 1`

# To run demo follow this video: 

https://www.youtube.com/watch?v=OWwtr_71cqI

-------------------------------

# To add a new experiment:
Appy patches according to jose instructions, and re-compile using:
`./catkin_make_release -j 1`

1. Move the data files to .autoware/data
1. move quicklaunch files to where the manager.launch file loads them from
1. edit quicklaunch files so they load the files correctly

# To run experiments
make sure these lines are in your .bashrc file
`source /opt/ros/kinetic/setup.bash`

`export PATH=${PATH}:/usr/local/autoware/bin`

`source ~/Autoware/ros/devel/setup.bash`

Open 3 terminals and run these commands:
`ros`

`cd ~/Autoware/ros && ./run`

`roslaunch manager manager.launch`

# Source
https://github.com/CPFL/Autoware/wiki/Source-Build

https://github.com/CPFL/Autoware/blob/master/docs/en/installation_with_drivepx2.md

___
<ins>
Install-CUDA-and-ssdCaffe.md
</ins>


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

___
<ins>
Install-Matlab.md
</ins>


Matlab version should be **2019a or lower** to be compatible with Prescan 2020.1.
Instructions to download Matlab can be found [here](https://intra.kth.se/it/programvara-o-system/programvara/installera/download/matlab-sso/mathworks-sign-in-and-activate-1.998290).

## List of Add-ons to be included during Matlab installation:
* Aerospace blockset
* Aerospace toolbox
* Computer vision toolbox
* DSP System Toolbox
* Image processing toolbox
* Matlab coder
* Navigation Toolbox (Only if you use Matlab 2019b or newer)
* Robotic systems toolbox
* ROS toolbox (Only if you use Matlab 2019b or newer)
* Signal processing toolbox
* Simulink coder

## List of Add-ons that can be installed from the Add-ons Explorer (after installation):
* MinGW-w64

## Create a symlink to the AD-EYE Simulnk library:
Run the Command Prompt as administrator and execute the following command
```
mklink C:\Users\adeye\Documents\MATLAB\adeye_lib.slx C:\Users\adeye\AD-EYE_Core\AD-EYE\lib\adeye_lib.slx
```

***
##### Next step: [Install PreScan](Install-PreScan)<br/>Back to the overview: [Installation](Installation)

___
<ins>
Install-PreScan.md
</ins>


The four installation files are in the box folder: https://kth.app.box.com/folder/53896402743. They must be placed on the desktop and the .exe one should be ran.

The user defined library folder directory should be set to `AD_EYE_Core\Prescan_models`.

The MATLAB application directory should be `C:\Program Files\MATLAB\R2019a`

The experiments directory should be set to `AD-EYE_Core\AD-EYE\Experiments`.

License string: 26000@licensa.iip.kth.se



***
##### Next step: [PreScan Code Generator](PreScan-Code-Generator)<br/>Back to the overview: [Installation](Installation)


___
<ins>
Install-ROS-Kinetic.md
</ins>


## Setup your sources.list
`sudo sh -c 'echo "deb http://packages.ros.org/ros/ubuntu $(lsb_release -sc) main" > /etc/apt/sources.list.d/ros-latest.list'`

## Set up your keys
`sudo apt-key adv --keyserver 'hkp://keyserver.ubuntu.com:80' --recv-key C1CF6E31E6BADE8868B172B4F42ED6FBAB17C654`

## Installation
`sudo apt-get update`

`sudo apt-get install ros-kinetic-desktop-full`

## Initialize rosdep
`sudo rosdep init`

`rosdep update`

## Environment setup
`echo "source /opt/ros/kinetic/setup.bash" >> ~/.bashrc`

`source ~/.bashrc`

## Dependencies for building packages

`sudo apt install python-rosinstall python-rosinstall-generator python-wstool build-essential`

## Source
http://wiki.ros.org/kinetic/Installation/Ubuntu


***
##### Next step: [Install CUDA and ssdCaffe](Install-CUDA-and-ssdCaffe)<br/>Back to the overview: [Installation](Installation)

___
<ins>
Install-VectorMapper.md
</ins>


## Cloning the repository

Open a terminal in the `AD-EYE_Core` folder. Make sure you are in the `dev` branch and type the following command:

` git submodule update --init --recursive`.

This will clone the `Pex_Data_Extraction` (vector mapper) repository which is a submodule of AD-EYE_Core.

## Linux dependencies

    sudo apt install python3-pip
    pip3 install --upgrade pip
    python3 -m pip install numpy
    python3 -m pip install bezier (if not not working try pip3 install bezier==0.9.0)
    python3 -m pip install matplotlib
    python3 -m pip install sphinx
    python3 -m pip install lxml
    sudo apt-get install python3-tk

## Windows dependencies

    python -m pip install numpy --user
    python -m pip install lxml --user
    python -m pip install bezier --user
    python -m pip install matplotlib --user
---


## Verifying if the Vector Mapper works

Run the vector mapper on W01_base_map following the instructions [here.](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Create-a-vector-map)
If there was no error the folder `AD-EYE_Core/Pex_Data_Extraction/pex2csv/csv` should now contain ten files.
<p align="center">
</p> 

If the folder is not there and the execution of main.py end with an error then the folder needs to be created by hand.

Support for traffic lights is not visible in the vector map plot that follows its creation. However, the file signaldata.csv should not be empty as W01_base_map contains traffic lights. If it is, it might be that a Prescan update changed how traffic lights are defined in the pex files. In that case, the vector mapper's code needs to be updated accordingly.


<!---
---
## Linux dependencies OLD

    sudo apt install python3-pip
    sudo add-apt-repository ppa:jonathonf/python-3.6
    sudo apt-get update
    sudo apt-get install python3.6
    sudo apt-get remove python3-lxml
    pip3.6 install lxml --user
    python3.6 -m pip install numpy
    python3.6 -m pip install bezier
    python3.6 -m pip install matplotlib
    python3.6 -m pip install sphinx
    sudo apt-get install python3.6-tk
-->

***
##### Back to the overview: [Installation](Installation)

___
<ins>
Instructions-for-applying-the-acs-patch.md
</ins>



To Download the kernel patch Image and Headers [click here](https://queuecumber.gitlab.io/linux-acs-override/)

Run the following commands by navigating to the respective folders where we have installed them

`sudo dpkg -i linux-headers-*-acso_*_amd64.deb`

`sudo dpkg -i linux-image-*-acso_*_amd64.deb`

After installing the acs patch we need to reboot the system and select the installed acs patch in GRUB.

Install Network Connectivity Drivers
------------------------------------

|  Name of the driver | Link to download the driver |
|---|---|
| libelf-dev | [Download from box](https://kth.app.box.com/file/744729680334) |
| 2.5G Ethernet LINUX driver r8125 (Source) | [Download from web](https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-gigabit-ethernet-pci-express-software) or [Download from box](https://kth.app.box.com/file/744717276830) | 
| Ethernet, Killer E3000 realtek-r8125 (Compiled)  |  [Download from web](https://github.com/awesometic/realtek-r8125-dkms/releases/tag/9.004.01-1) or [Download from box](https://kth.app.box.com/file/744734148672)| 
| dkms_2.2.0.3-2  |  [Download from box](https://kth.app.box.com/file/744717077500) | 
| Installing dkms drivers without internet|  [Instructions here](https://support.killernetworking.com/knowledge-base/killer-ax1650-in-debian-ubuntu-16-04-without-internet-access/) | 
| A6100 wifi adapter | [git](https://github.com/abperiasamy/rtl8812AU_8821AU_linux.git) |

Run the following commands by navigating to the respective folders where we have installed them

1. `sudo dpkg -i dkms_***-***_all.deb`

2. `sudo dpkg -i libelf-dev_***-***_amd64.deb` (might have a dependency error, if so, just carry on)`

3. `sudo sh autorun.sh` (Source Version before running this command extract the contents and then from the folder created run the file autorun.sh)

   (The alternative is using the compiled version: `sudo dpkg -i realtek-r8125-***_amd64.deb`. Note that it might not work with the acs patch)

5. Reboot the system.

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
| adeye08u | 5.7.5-acso | NVIDIA-Linux-x86_64-450.80.02.run |

Tutorial: https://www.youtube.com/watch?v=JBEzshbGPhQ (guide for ACS Kernel patch)





___
<ins>
Known-bugs-and-possible-workarounds.md
</ins>


## One Page Wiki

If you have a issue that is probably listed somewhare on the wiki but you cannot fnd where use the [one page wiki](One-Page-Wiki). It is a concatenation of all the other pages to allow easy search using `ctrl-f`.
Once you find the interesting part, the preceding underlined text indicates which pages it comes from.

## Useful links

[Visual C++ Runtime Library: Runtime Error](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Error_1_VcPP)

[Installation of Autoware: Bugs and how to fix them](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/BugAutoware)


## Issues with graphics drivers and Ubuntu

Many of the issues encountered on Ubuntu connected to the drivers are listed [here](Install-CUDA-and-ssdCaffe)


___
<ins>
Modding-Cities-Skylines-game.md
</ins>


# Summary
* [Get Started](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#get-started)
  * [Useful Links](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#useful-links)
  * [Visual Studio Setup](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#visual-studio-setup)
  * [Write a simple Mod](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#write-a-simple-mod)
* [Using ModTools for reverse engineering](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#using-modtools-for-reverse-engineering)
* [Parameters for data collection](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#parameters-for-data-collection)

# Get started
[Back to summary](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#summary)
## Useful links
* [CSL Modding page ](https://cslmodding.info/)
* [Modding API - Cities: Skylines](https://skylines.paradoxwikis.com/Modding_API#Official_Modding_API)
* [For Mod Setup](https://skylines.paradoxwikis.com/Advanced_Mod_Setup)
* [Modding Basic](https://skylines.paradoxwikis.com/Modding_Basics)
* [ILSpy C# Decompiler](https://github.com/icsharpcode/ILSpy)
* [Boformer's tutorials](https://community.simtropolis.com/forums/topic/73404-modding-tutorial-0-your-first-mod/) Very useful
## Visual Studio setup

* Download Visual Studio 2019, choosing "Community". 
* Open the "Visual Studio Installer" then. Select **.NET desktop development** and then select the **.NET Framework** of your choice.


* Open Visual Studio 2019 and create a new project, find and select **Class Library (.NET Framework)**


* Give the project a name, the location should be here →`C:\Users\adeye\AppData\Local\Colossal Order\Cities_Skylines\Addons\Mods`. There should be a way to use the location of your choice but so far this method works. Do not forget to tick "**Place solution and project in the same directory**"


## Write a simple mod
* First, the reference have to be added to the project. Go to **References → Add Reference → Browse**


`C:\Program Files (x86)\Steam\steamapps\workshop\content\255710\530771650` (for PrefabHook - it is a game mod needed to make the mod working)


`C:\Program Files (x86)\Steam\steamapps\common\Cities_Skylines\Cities_Data\Managed` (for all the important assemblies)


* After selecting the assemblies (in the picture above the most important ones are highlighted ) add them and tick them.


* We can now write a litte first mod: There is a class called class1.cs, delete it (or rename it). **Right click on the .csproj → Add → New Item → Class → Give your class a name (for instance "MyFirstMod") → Click on Add**. 

* Replace all the code with: 

***
`using System;                                                                                                                                      
using ICities;
namespace Wiki
{
	public class MyFirstMod : IUserMod
	{
		public string Name => "First Mod";
		public string Description => "My First Mod";
	}
}`

***


* Right click on the .csproj (here it is called Wiki) go to properties then Build Events copy and paste the following for the post build event: 

    `_mkdir "%25LOCALAPPDATA%25\Colossal Order\Cities_Skylines\Addons\Mods\$(SolutionName)"
     del "%25LOCALAPPDATA%25\Colossal Order\Cities_Skylines\Addons\Mods\$(SolutionName)\$(TargetFileName)"
     xcopy /y "$(TargetPath)" "%25LOCALAPPDATA%25\Colossal Order\Cities_Skylines\Addons\Mods\$(SolutionName)"_`

* **IMPORTANT NOTE**: Unfortunatly, the post build event sometimes won't work. In that case, **copy** 
(From →`C:\Users\adeye\AppData\Local\Colossal Order\Cities_Skylines\Addons\Mods\Wiki\bin\Debug`)  
and **paste** 
(here →`C:\Users\adeye\AppData\Local\Colossal Order\Cities_Skylines\Addons\Mods\Wiki\`) the .dll (with the name of the project, here it is Wiki.dll)


* **Open the game → Content manager → Mod (or Camera Script)**. If the mod does not appear, make sure you have copied the .dll to the good place, and restart the game. The mod is likely to appear in "Camera Script" but when some improvement will be made, the mod might change its location to "Mod".




* Toggle the button On/Off to activate or desactivate the mod (the mod does nothing yet).

# Using ModTools for reverse engineering 
[Back to summary](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#summary)
* ModTools is a Mod for Cities: Skylines [Steam ModTools: For more info](https://steamcommunity.com/sharedfiles/filedetails/?id=450877484)

* By clicking the arrow on top right corner, the objects explorer will be enabled. By hoovering with the mouse on an object, its ID and asset name can be seen. It works for cars, buildings, roads, pedestrians...



* When hoovering on a car, open the scene explorer by clicking on the left mouse button. It will open all information related to the selected car for instance: his ID, his location, his velocity, the current path ID and many more.The "path" of the selected vehicle appears at the top of the window, it is important when coding because it shows from where the selected objects can be accessed (the class name for instance, for vehicles it will be VehicleManager). 


* Clicking on the road will also open the scene explorer. From there it is possible to have access to the "path",  the class is called "NetManager",it deals with the roads. This road is surrounded by nodes, it is possible to have access to the IDs of those nodes. In addition, the left and right roads can be accessible (if they are existing).



* By clicking on the nodes, you will also have access to the node's information:


* If we go back to the vehicles scene explorer, one can find something called Path. At the right there is a button called "Show path unit" and clicking on it will show you the following (see below). A path is composed of 12 positions (road segments). When we are at the end of the path, an other path is attributed to the vehicle.


# Parameters for data collection
[Back to summary](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#summary)
* There are four parameters displayed here:



* The opening angle will ignore everything that is not in front of the vehicle, see the angle below:


* The "Angle moving forward" will ignore the vehicles going the same way that the vehicle collecting data. 


* The "Angle moving backward" will ignore the vehicles going the same way but in the other direction that the vehicle collecting data. 


* And the distance from the vehicle.

___
<ins>
Nvidia-Drive-PX2-Hardware.md
</ins>


## General Specification

**Computing:** 

2 Tegra X2 SoCs

2 Pascal GPUs

**CPU (Tegra X2):** 

2 x 4 ARM Cortex A57 cores

2 x 2 Denver cores

**GPU:** 

2 x Parker GPGPU (Tegra X2)

2 x dGPU (descrete GPU)

**Memory:**

6.3 GB

**Storage:**

43.2 GB

**Connectors:**

An overview of the available connectors together with information on how to connect utilities can be found [here](https://docs.nvidia.com/drive/nvvib_docs/index.html#page/NVIDIA%2520DRIVE%2520Linux%2520SDK%2520Development%2520Guide%2Fboard_hardware_dpx2.html%23).

Other information regarding the Drive PX2 platform can be found [here](https://docs.nvidia.com/drive/nvvib_docs/index.html#page/NVIDIA%2520DRIVE%2520Linux%2520SDK%2520Development%2520Guide%2Fget_started_dpx.html%23).

## Tegra X2 (Parker series)
The board has two Tegra X2 (Parker) System on Chips (SoCs). Each SoC has a coherent multicore processor that has 2 NVIDIA Denver 2 ARM cores and 4 ARM Cortex-A57 cores. The Denver 2 cores each have 128KB Instruction and 64KB Data level 1 cache and 2MB shared level 2 unified cache.

On each SoC is also a GPU implemented which is built on NVIDIA's Pascal architecture. The GPU has 256 CUDA cores and supports all the same features as discrete NVIDIA GPUs.

The SoCs also as other peripherals such as Audio Processing Engine (APE), Always-On Sensor Processing (AON/SPE), Video Decoder and Encoder, Boot and Power Management Processor (BPMP), Safty and Camera Engine (SCE) and more. A functional block diagram and more detailed information could be found in the [Technical Reference Manual](https://developer.nvidia.com/embedded/dlc/parker-series-trm) for the Parker series.

## Graphical Processing Units
There are 4 GPUs present on the platform. One in each Tegra X2 SoC and two discrete GPUs both built on NVIDIAs [Pascal architecture](https://www.nvidia.com/en-us/data-center/pascal-gpu-architecture/). Useful information could be retrieved by running `deviceQuery` with the following commands in the terminal.
```
sudo cd /usr/local/cuda/samples/1_Utilities/deviceQuery
```

```
sudo ./deviceQuery
```
Below are some of the parameters generated by `deviceQuery` stated.

| Parameter                                     | Discrete GPU        | Integrated GPU (Tegra X2)     |
| --------------------------------------------- | ------------------- | ----------------------------- |
| Total amount of global memory                 | 3840 MBytes         | 6402 MBytes (Shared with CPU) |
| Multiprocessors (MP)                          | 9                   | 2                             |
| CUDA Cores/MP                                 | 128                 | 128                           |
| CUDA Cores (total)                            | 1152                | 256                           |
| GPU Max Clock rate                            | 1290 MHz (1.29 GHz) | 1275 MHz (1.27 GHz)           |
| Memory Clock rate                             | 3003 Mhz            | 1600 Mhz                      | 
| Memory Bus Width                              | 128-bit             | 128-bit                       |
| L2 Cache Size                                 | 1048576 bytes       | 524288 bytes                  |
| Total amount of constant memory               | 65536 bytes         | 65536 bytes                   |
| Total amount of shared memory per block:      | 49152 bytes         | 49152 bytes                   |
| Total number of registers available per block | 65536               | 32768                         |
| Warp size                                     | 32                  | 32                            |
| Maximum number of threads per multiprocessor  | 2048                | 2048                          |
| Maximum number of threads per block           | 1024                | 1024                          |

___
<ins>
One-Computer-Setup.md
</ins>


# One Computer Setup

This guide provides the steps to establish a One Computer Setup, which consists of doing a GPU passthrough (or PCI passthrough) and setup a Virtual Machine that will run on the isolated GPU. 

Essentially, with the PCI passthrough, one of the GPUs is isolated from the NVIDIA driver and a dummy driver is loaded there instead. 

For its part, the VM allows to have 2 OS running on the same computer at the same moment, with great graphic performance (it is not always the case with standard virtual machines without GPU passthrough).

_**WARNING : Before attempting anything further, we highly recommend to read this guide in its entirety and the links in the references section.**_

## Specifications

This guide has been tested with the following machine:
- AMD Ryzen Threadripper 2950X 16-Core
- 64 GB of RAM
- 2x NVidia RTX 2080Ti
- Ubuntu 16.04
- Windows 10 for the virtual Machine

## GPU Isolation

Before doing anything, update BIOS to latest available version.

Then, in BIOS :
- Disable all raid configuration (in Advanced -> AMD PBS)
- Enable Enumarate all IOMMU in IVRS (in Advanced -> AMD PBS)
- Turn on VT-d / SVM Mode (in advanced -> CPU Configuration)

***

### NVidia settings

First of all, attach one monitor to a GPU, and another monitor to the **other** GPU.
Then go to the NVidia settings by typing `sudo gksu nvidia-settings` (the "sudo" is important as we'll change the configuration of the X-server). 

Go to the X server Display configuration. Enable the screen connected to the second GPU. Activate the Xinerama setting.

Before continuing, Ubuntu should show the display on both monitors.

***

### Enabling IOMMU

First, enable IOMMU by modifying the GRUB config: `sudo nano /etc/default/grub`

and edit it to match: 
- `GRUB_CMDLINE_LINUX_DEFAULT="amd_iommu=on iommu=pt kvm_amd.npt=1"` if you run on an AMD CPU
- `GRUB_CMDLINE_LINUX_DEFAULT="quiet splash intel_iommu=on vfio_iommu_type1.allow_unsafe_interrupts=1 pcie_acs_override=downstream` if you run on an Intel CPU

afterwards use: `sudo update-grub` and reboot your system.

Afterwards one can verify if iommu is enabled: 
`dmesg |grep AMD-Vi` (for AMD CPU)
`dmesg | grep -i iommu` (for Intel CPU)

***

### Identification of the guest GPU

To list all the IOMMU Groups and devices, run the following command:

`find /sys/kernel/iommu_groups -type l`

You should get an output of this type:

``` 
/sys/kernel/iommu_groups/7/devices/0000:00:15.1
/sys/kernel/iommu_groups/7/devices/0000:00:15.0
/sys/kernel/iommu_groups/15/devices/0000:03:00.0
/sys/kernel/iommu_groups/5/devices/0000:00:14.2
/sys/kernel/iommu_groups/5/devices/0000:00:14.0
/sys/kernel/iommu_groups/13/devices/0000:01:00.2
/sys/kernel/iommu_groups/13/devices/0000:01:00.0
/sys/kernel/iommu_groups/13/devices/0000:01:00.3
/sys/kernel/iommu_groups/13/devices/0000:01:00.1
/sys/kernel/iommu_groups/3/devices/0000:00:08.0
/sys/kernel/iommu_groups/11/devices/0000:00:1c.0
/sys/kernel/iommu_groups/1/devices/0000:00:01.0
/sys/kernel/iommu_groups/8/devices/0000:00:16.0
/sys/kernel/iommu_groups/16/devices/0000:04:00.0
/sys/kernel/iommu_groups/6/devices/0000:00:14.3
/sys/kernel/iommu_groups/14/devices/0000:02:00.2
/sys/kernel/iommu_groups/14/devices/0000:02:00.0
/sys/kernel/iommu_groups/14/devices/0000:02:00.3
/sys/kernel/iommu_groups/14/devices/0000:02:00.1
/sys/kernel/iommu_groups/4/devices/0000:00:12.0
/sys/kernel/iommu_groups/12/devices/0000:00:1f.0
/sys/kernel/iommu_groups/12/devices/0000:00:1f.5
/sys/kernel/iommu_groups/12/devices/0000:00:1f.3
/sys/kernel/iommu_groups/12/devices/0000:00:1f.4
/sys/kernel/iommu_groups/2/devices/0000:00:01.1
/sys/kernel/iommu_groups/10/devices/0000:00:1b.0
/sys/kernel/iommu_groups/0/devices/0000:00:00.0
/sys/kernel/iommu_groups/9/devices/0000:00:17.0
```
OR 

`(for d in /sys/kernel/iommu_groups/*/devices/*; do n=${d#*/iommu_groups/*}; n=${n%%/*}; printf 'IOMMU Group %s ' "$n"; lspci -nns "${d##*/}"; done;) | grep NVIDIA`

You should get an output of this type:

```
IOMMU Group 16 0a:00.0 VGA compatible controller [0300]: NVIDIA Corporation Device [10de:1e04] (rev a1)
IOMMU Group 16 0a:00.1 Audio device [0403]: NVIDIA Corporation Device [10de:10f7] (rev a1)
IOMMU Group 16 0a:00.2 USB controller [0c03]: NVIDIA Corporation Device [10de:1ad6] (rev a1)
IOMMU Group 16 0a:00.3 Serial bus controller [0c80]: NVIDIA Corporation Device [10de:1ad7] (rev a1)
IOMMU Group 34 42:00.0 VGA compatible controller [0300]: NVIDIA Corporation Device [10de:1e04] (rev a1)
IOMMU Group 34 42:00.1 Audio device [0403]: NVIDIA Corporation Device [10de:10f7] (rev a1)
IOMMU Group 34 42:00.2 USB controller [0c03]: NVIDIA Corporation Device [10de:1ad6] (rev a1)
IOMMU Group 34 42:00.3 Serial bus controller [0c80]: NVIDIA Corporation Device [10de:1ad7] (rev a1)
```

**I would recommend to store this output into a text file, so you won't have to run this command multiple times.**

_**Every device group must be passed through together. A passthrough of only one of the devices will not work.**_
Each GPU typically also has an audio device associated with it that must also "passed through". In the latest NVidia GPUs, like the RTX2000 series, you will also see a USB bus manager. That is due to the USB-c port on the GPU.

If the iommu grouping is not successful we need to apply acs patch. [Click here for instructions](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Instructions-for-applying-the-acs-patch)

***

### Isolation of the selected GPU

_Remark : the first GPU in the IOMMU Groups is not necessarely the first on the motherboard._

In the vfio-pci-override-vga.sh file, add one line for each sub-component of the GPU (4 for the NVidia RTX for example). Example bellow :

```
echo "vfio-pci" > /sys/bus/pci/devices/0000:02:00.0/driver_override
echo "vfio-pci" > /sys/bus/pci/devices/0000:02:00.1/driver_override
echo "vfio-pci" > /sys/bus/pci/devices/0000:02:00.2/driver_override
echo "vfio-pci" > /sys/bus/pci/devices/0000:02:00.3/driver_override
```

Then, 
- place file vfio.conf in /etc/modprobe.d/
 Add the following:
```
##merged blacklists. current config chooses nvidia drivers.
##rmmod and modprobe -i do not work here. move kernel module commands to the installed .sh file
blacklist nouveau
blacklist lbm-nouveau
options nouveau modeset=0
alias nouveau off
alias lbm_nouveau off
#softdep nouveau pre: vfio-pci
#softdep nvidia pre: nouveau ##check if this line or softdeps are required at all.
install vfio-pci /sbin/vfio-pci-override-vga.sh
options vfio-pci ids=0000:02:00.0,0000:02:00.1,0000:02:00.2,0000:02:00.3
```

- place file vfio-pci-override-vga.sh in /sbin/
- make the .sh file executable "chmod u+x /sbin/vfio-pci-override-vga.sh"

Create separately the file /etc/modprobe.d/nvidia.conf which contains :

```
softdep nvidia_430 pre: vfio-pci (might be the only useful line)
softdep nouveau pre: vfio-pci
softdep nvidia pre: vfio-pci
softdep nvidia-* pre: vfio-pci
softdep nvidia_* pre: vfio-pci
```

Run `sudo update-initramfs -u` to update your boot image. Reboot.

In case of success, only one of your GPUs will be capable of showing you the login screen, the one that you have not overridden. Else, both screens display information as before.

run `lspci -nk` to confirm the isolation. You might get an output as this one:

```
0a:00.0 0300: 10de:1e04 (rev a1)
	Subsystem: 1462:3711
	Kernel driver in use: vfio-pci
	Kernel modules: nvidiafb, nouveau, nvidia_drm, nvidia
0a:00.1 0403: 10de:10f7 (rev a1)
	Subsystem: 1462:3711
	Kernel driver in use: vfio-pci
	Kernel modules: snd_hda_intel
0a:00.2 0c03: 10de:1ad6 (rev a1)
	Subsystem: 1462:3711
	Kernel driver in use: vfio-pci
0a:00.3 0c80: 10de:1ad7 (rev a1)
	Subsystem: 1462:3711
	Kernel driver in use: vfio-pci
```

If the isolation is successful, the Kernel driver in use for the isolated GPU is vfio-pci. A failure will show the NVIDIA/nouveau module in use which will mean that you have to debug what went wrong.

***

## Virtual Machine

### Prerequisites

Before starting, install the virtualization manager and related software via: `sudo apt-get install qemu-kvm libvirt-bin libvirt-daemon-system bridge-utils virt-manager ovmf hugepages`

Download the stable VirtIO: https://docs.fedoraproject.org/en-US/quick-docs/creating-windows-virtual-machines-using-virtio-drivers/index.html

This ISO file will be used later on during the setup.

***

### Setup of the VM

Open Virt Manager.

We'll first do a VM that will be temporary.

Select first to setup the VM with an iso file. Search for the Windows iso (that can be downloaded from the Box).

Then, select 2 cores and 4096 GB of RAM. Assign 100GB at least (150 would be better).
Select **Customize before installation** in the last window.

_Remark: Leave all network settings as is (no need to setup a bridge network in our case)._

In the parameters of the VM, change the following settings:
- Overview : Bios (seems to work better for RTX GPU, UEFI is adviced for all other type of Nvidia GPU) ; leave the chipset as is
- CPU : Core2duo
- Disk 1 -> Advanced options -> Disk bus : VirtIO
- IDE CDROM 1 : select the Windows iso
- Add Hardware -> Storage -> Select or create custom storage -> VitIO driver -> Device Type : CDROM
- Boot Options : Select VirtIO Disk 1, IDE CDROM 1 & 2 and put them in the following order : CDROM 1 > VirtIO Disk 1 > CDROM 2
- Add Hardware -> PCI Host Device -> Add the GPU ids (all of them)

***

### Windows installation

When selecting the storage on which to install Windows, select install drivers -> Browse and select the right storage driver (usually `viostor/`). Then follow the steps until windows boots on desktop screen.

Once you've booted in Windows, go to device manager and install the missing drivers from the VirtIO CDROM.

If you get error code 43 for your GPU, don't panic and shutdown Windows. This error can occur when the NVidia driver in the windows VM detects that it is running in a virtual environment.

Then execute the following command: `virsh dumpxml VMtodumpfrom > NewXMLfile`. This will copy the config file of the VM you just set up.

Modify this new xml file to have the first lines like this :

```
<domain type='kvm' xmlns:qemu='http://libvirt.org/schemas/domain/qemu/1.0'>
  <name>NAME_OF_THE_NEW_VM</name>
  <title>NAME_OF_THE_NEW_VM</title>
```

Remove the line defining the `uuid` of the VM (this line is normally located just under the `name` line).

Then copy the following lines between `</vcpu>` and `<os>` :

```
<qemu:commandline>
<qemu:arg value='-cpu'/> 
<qemu:arg value='host,kvm=off,hv_relaxed,hv_spinlocks=0x1fff,hv_vapic,hv_time,hv_vendor_id=whatever'/>
</qemu:commandline>
```

To have better performance, we'll use hugepages. This feature is enabled by adding the following lines just after the previous qemu:commandline ones:

```
<memoryBacking>
  <hugepages/>
</memoryBacking>
```

Important : if you see a path between `<nvram>` and `</nvram>` then something went wrong during the installation (Make sure you choose BIOS instead of UEFI as a firmware setting in overview)

Execute : `virsh define NewXMLfile` (We define a new VM from the file we just modified). To ensure that the changes are taken into account, close VirtManager and run `sudo systemctl restart libvirtd`.

Reboot VirtManager and launch your VM. It should boot on the secondary screen. Make sure Windows detect and use the assign GPU (the one you isolated). If it´s the case then you are done with the One Computer Setup!! Well played !! 🥇
 
***


### In case of blue screen of death at boot...

If you have a **blue screen** at startup of the VM, exectute the following command lines :

`echo 1 > /sys/module/kvm/parameters/ignore_msrs` (root access required)

Then create a .conf file in `/etc/modprobe.d/` (for example `kvm.conf`) that includes the line : `options kvm ignore_msrs=1`

Set the CPU configuration to "host-passthrough" (enter it by hand as it doesn't exist in the list) in virt Manager.

Also in virt-manager, make sure that the display is configured as "Display VNC" (type: VNC server and Adress: Localhost only).

Once it has booted on the secondary screen, shutdown the VM and assign half the RAM to the VM. For the CPU, check Copy host CPU configuration and manually set CPU topology.
In my case, with a 32 threads CPU, I gave 1 socket 8 cores and 2 threads. For each the RAM and and the CPU, in the current allocation, set the maximal allocation (16 cores and 32GB RAM in my case).
In windows, make sure it uses the hardware you gave to the VM.

🎊 _**Congratulations, the setup is finished**_ 🎊


## References

http://mathiashueber.com/amd-ryzen-based-passthrough-setup-between-xubuntu-16-04-and-windows-10/ (maybe the most useful if the setup is done with a Ryzen CPU)

http://mathiashueber.com/ryzen-based-virtual-machine-passthrough-setup-ubuntu-18-04/

https://wiki.archlinux.org/index.php/PCI_passthrough_via_OVMF

https://bufferoverflow.io/gpu-passthrough/

https://blog.zerosector.io/2018/07/28/kvm-qemu-windows-10-gpu-passthrough/

https://heiko-sieger.info/running-windows-10-on-linux-using-kvm-with-vga-passthrough/#The_Need

___
<ins>
OpenSCENARIO.md
</ins>


OpenSCENARIO is a standard format to describe dynamic content in driving situations.
 
A description of the format can be found here: [ASAM OpenSCENARIO user guide](https://releases.asam.net/OpenSCENARIO/1.0.0/ASAM_OpenSCENARIO_BS-1-2_User-Guide_V1-0-0.html).

### OpenSCENARIO in AD-EYE

* [Run OpenSCENARIO](Running-an-OpenScenario)  
* [Creating map for OpenSCENARIO](Creating-map-for-OpenSCENARIO)  
* [Creating an OpenSCENARIO file](Creating-an-OpenSCENARIO-file-with-Variations)  
* [Function description](Function-Walkthrough)  

___
<ins>
Other-Pages.md
</ins>




## Creating from real world data

* [Create a point cloud map from a rosbag](pointcloud_map_from_rosbag)  
* [Create map from OpenStreetMap](Create-map-from-OpenStreetMap)  
* [Add roads and actors to Pex file](Add-road-and-actors-to-Pex-file)  


## Working with City skylines

* [Extraction of 3d models from Cities Skylines](Extraction-of-3d-models-from-Cities-Skylines-game-and-incorporation-in-PreScan)  
* [Modding Cities Skylines game](Modding-Cities-Skylines-game)  

## Other

* [ROS message sizes in Simulink](ROS-message-sizes-in-Simulink)  
* [Video creation](Video-creation)
* [Retrain a CNN on a custom dataset with ssdCaffe](Retrain-a-CNN-with-ssdCaffe)  
* [Store static objects layer in a file](Store-static-grid-map-layer-in-file)

___
<ins>
pointcloud_map_from_rosbag.md
</ins>


# Autoware

Autoware gives the node _ndt_mapping_, which can be used in order to create point cloud maps from rosbags.

In the _Autoware manager_, _computing_ tab, then _Localization_ and _lidar_localize_ section. Click on _app_ to tweak parameters.


We can chose to use the IMU and/or the odometry data in order to improve results.

### Running the mapping process

A video showing steps to do can be found here : https://www.youtube.com/watch?v=ss6Blrz23h8

Basically, here are the steps:

1. First, go to _Simulation_ tab and select the rosbag file.

2. Click _Play_ and then _Pause_ to set rosparam _use_sim_time_ to true.

3. Go to _Setup_ tab, input parameters related to relative position between the vehicle and localizer, push _TF_ and push _Vehicle Model_
(if you leave the space blank, the default model will be loaded.).

4. On _computing_, select _ndt_mapping_ (and eventually, tweak the parameters clicking on the _app_ button).

5. _ndt_mapping_ will read from _/points_raw_ \
If the pointcloud is being published in a different topic, use the _relay_ tool in a terminal window: \
`rosrun topic_tools relay /front/velodyne_points /points_raw`

6. You can visualize the mapping process with _rviz_. A configuration file can be found in `<Autoware>/src/.config/rviz/ndt_mapping.rviz`

7. After finishing the mapping, click the _app_ button of _ndt_mapping_ and input the name of the PCD file and filter resolution, and click _PCD OUTOUT_.
The PCD file will be output in the directory you specified.

### Parameters description

Some descriptions are given in tooltips by hovering the mouse over the parameter label.

Here are some extra informations about some parameters:

* `Resolution`: \
Too low and it just do not work at all, to high and some tilt errors occurs.

* `Step size`: \
When increasing the value, the accuracy is reduced (especially when the car turns).

* `Transformation Epsilon`: \
Looks like a tolerance value.

* `Maximum iterations`: \
It could be good to increase this value but regarding the output console, the number of iterations is
rarely above 10 and the algorithm seems to converge each time.

* `Leaf Size`: \
Increasing this value gives better results: lines appears well aligned (windows edges and railing). But it also increase the computation time.

* `Minimum Scan Range`: \
Useful in order to remove the car footprint.

* `Maximum Scan Range`: \
A error in rotation makes far edges much more misaligned than close ones. So it is better not to have a too high value, especially if the car run everywhere.
Also, having long lines may helps to have a correct alignment of the point clouds.

* `Minimum Add Scan Shift`: \
Depends on the point cloud density that we want.

* `Method Type`:
    * We always used the _generic_ method which works well and is reliable.
    * The _Anh_ method (name of its creator) appears to be more memory consuming.
    * The _openmp_ method (which may be a multi-threading implementation to the generic one) simply do not work properly.

Finally, values on the image above are the ones that gives really good results after tests.
Anyway, most of the parameters do not change the results a lot when they are different.


### Merging multiple maps

If you want to merge multiple maps provided by multiple mappings, you will have to do it by hand (at the moment, nothing else has worked).

One way to do it is to use _rviz_ :

We want to load two point cloud maps in two different frames and use the _static_transform_publisher_ to move one map against the other.

So, we modified the code of the _point_map_loader_ from Autoware (_Autoware/ros/src/data/packages/map_file/nodes/points_map_loader_) in order
to publish the map in another frame.\
You can download the modified node [here](files/pcloader.zip).\

We use the Autoware _Map_ tab to load the first map (it will be published in the topic _points_map_ and frame _map_).

Then we use our modified point cloud loader to published the second map in the frame _map2_.\
We run it with the command
`rosrun pcloader pcloader <topic> <frame_id> <pcd files> ...`


Now, the painful part begins, we use the _static_transform_publisher_ to move the second map by hand. \
`static_transform_publisher x y z yaw pitch roll map map2`


When you have found the perfect transformation for your second map, you can apply it to the point cloud (with Matlab for example).

# MATLAB

The first thing we try was to create the map with Matlab. Finally, the maps provided by Autoware are way better but here is the methods
with Matlab. It will give steps to do and functions to use to manipulate point clouds in Matlab.

We based our work on a Matlab tutorial which explains how to proceed : https://www.mathworks.com/help/driving/examples/build-a-map-from-lidar-data.html \
Also, another Matlab page explains how to deal with rosbags : https://www.mathworks.com/help/ros/ug/work-with-rosbag-logfiles.html

Then, we built [our own script](files/LidarMapBuilder.m) in order to create maps.

Here are the different steps to consider :

1. Process the next point cloud to merge with the map. \
This step consists in removing the car footprint, the ground and eventually remove some noise.
 * user-defined function `processPointCloud()`


2. Downsample the next point cloud. \
This step is necessary to reduce the computation time and improve accuracy.
 * Matlab built-in function `pcdownsample()`


3. Register the next point cloud against the map. \
It is in this step that the NDT algorithm is used. The registration process gives a transformation to apply to the next point cloud
in order to place it properly inside the map.
 * Matlab built-in function `pcregisterndt()` for registering
 * Matlab built-in function `pctransform()` to apply the transformation


4. Merge the point cloud with the map.
 * Matlab built-in function `pcmerge()`

This is the main loop to create a map, some additional things are done in order to improve the result.

First, the point cloud data are really large, so we proceed only a part of the rosbag at a time.

The main improvement consists in the estimation of the transformation. We can estimate a transformation in order to help the algorithm
and improve the results.
* The first approach consists in assuming the car has a constant speed so the next transformation can be
estimated as the same as the previous one.

* Then, we can use some sensors data (in this case the IMU) to estimate the rotational part of the transformation.

This second point is a bit unclear in the tutorial. In our case, we consider the first point cloud as the reference, so every other
point clouds needs to be oriented against the first one. So, we use the IMU information of the first point cloud against the information of the
current point cloud. Then we have an estimation of the rotational transformation to apply.

In the tutorial, the initial transformation is given as an argument of the registration function. The problem is that, the registration
function rely too much on that initial transformation and do not change a lot from it. \
So, we are doing things a bit differently : \
We apply the rotational transformation (given by the IMU data) to the next point cloud before the registration. The initial transformation
given to the registration function consists only on the previous translation part. Using this method, we get the best results as we can with
Matlab.


___
<ins>
PreScan-Code-Generator.md
</ins>


# Visual Studio required components
.NET
* 	.NET Framework 4.6.1 SDK
* 	.NET Framework 4.6.1 targeting pack

Code tools
* 	Static analysis tools (optional, outdated?)
* 	Text Template Transformations

Compilers, build tools, and runtimes
* 	C# and Visual Basic Roslyn compilers
* 	C++ Universal Windows Platform tools for ARM64
* 	C++/CLI support
* 	MSBuild
* 	VC++ 2017 version 15.4 v14.11 toolset
* 	VC++ 2017 version 15.9 v14.16 latest v141 tools
* 	Visual C++ 2017 Redistributable Update
* 	Visual C++ compilers and libraries for ARM64

Debugging and testing
* 	C++ profiling tools

Development activities
* 	C++ for Linux Development
* 	Visual C++ tools for CMake and Linux (optional, outdated?)
* 	C++ core features

Games and Graphics
* 	Graphics debugger and GPU profiler for DirectX

SDKs, libraries, and frameworks
* 	Graphics Tools Windows 8.1 SDK (optional, outdated?)
* 	Windows 10 SDK(10.0.177763.0)

***
##### Back to the overview: [Installation](Installation)

___
<ins>
PreScan-Matlab-setup.md
</ins>


run('C:/Program Files/PreScan/PreScan_8.6.0/prescan_startup.p')
setenv('PRESCAN','C:\Program Files\Prescan\Prescan_8.6.0');
setenv('PRESCAN_BUILD','C:\Program Files\Prescan\Prescan_8.6.0');
setenv('PRESCAN_DATA','C:\Program Files\Prescan\Prescan_8.6.0');
setenv('PYTHONPATH','C:\Program Files\Prescan\Prescan_8.6.0\bin\python27.zip;C:\Program Files\Prescan\Prescan_8.6.0\bin\python27.zip');
setenv('PATH',[getenv('PATH') ';C:\Program Files\Prescan\Prescan_8.6.0\bin']);

___
<ins>
Raw-documents.md
</ins>


|File|
|--|
|[General_diagram.pdf](files/1.General_Diagram.pdf)|
|[General_Diagram.vsdx](files/1.General_Diagram.vsdx)|
|[Vector_map_visio.vsdx](files/1.Vector_map_visio.vsdx)|
|[Lane_change-Code_diagram.vsdx](files/2.Lane_change-Code_diagram.vsdx)|
|[Trafic_light_recognition-Code_diagram.vsdx](files/2.Trafic_light_recognition-Code_diagram.vsdx)|
|[Behavior_selector_flowchart.pdf](Diagrams/Behavior_selector_flowchart.pdf)|
|[Behavior_Selector_Flowchart.vsdx](files/3.Behavior_Selector-Flowchart.vsdx)|
|[Cost_Calculation_Flowchart.vsdx](files/4.Cost_Calculation-Flowchart.vsdx)|
|[Git_diagram.vsdx](files/5.Git_diagram.vsdx)|
|[Camera_matrix.xlsx](files/Camera_matrix.xlsx)|
|[EntryLane.pptx](files/EntryLane.pptx)|
|[List_of_monitoring_topics.xlsx](files/List_of_monitoring_topics.xlsx)|
|[List_of_parameters_from_matlab.xlsx](files/List_of_parameters_from_matlab.xlsx)|
|[Params.xlsx](files/Params.xlsx)|
|[Pex2csv_diagram.pptx](files/Pex2csv_diagram.pptx)|
|[Quick_Start_Files.xlsx](files/Quick_Start_Files.xlsx)|
|[Traffic_lights_in_vector_maps.pptx](files/Traffic_lights_in_vector_maps.pptx)|

___
<ins>
RCV-state-machine.md
</ins>


The RCV state machine is entirely in `manager.py`.

States numbers are defined to know which state the vehicle is in (since the features lists are not necessarily unique). 

Features lists define which features are activated for each state as shown in the following code excerpt. Modifying these lists allows to change the features per state.

    # FEATURES ORDER:         [RVIZ,     MAP,      SENSING,  LOCALIZATION, FAKE_LOCALIZATION, DETECTION, MISSION_PLANNING, MOTION_PLANNING, SWITCH,   SSMP, RECORDING]      # DISABLED = false = wait | ENABLED = True = run
    INITIALIZING_STATE =      [True,    True,        False,         False,             False,     False,             True,           False,   True,   False,    False]



The change of state can be done by publishing a Boolean on a certain topic according to the following diagram. 


### Rosbags

Rosbags are saved in the path defined in the variable `ROSBAG_PATH` (not this path is from home as later ~ is added as a prefix)

Bash is used to start and stop rosbags recordings.

___
<ins>
Remote-Desktop-on-the-VM.md
</ins>


### Enabling remote desktop by port forwarding

To enable remote desktop access to the windows virtual machine the Ubuntu host needs to forward all incoming connections on the Remote Desktop port (3389).

Typing the following commands with the proper IP adresses (130.237.59.134 is in this example the public IP while 192.168.122.125 is the address of the VM on the NAT and 192.168.122.1 the address of Ubuntu on the NAT) will enable the port forwarding.

```
sudo iptables -t nat -A PREROUTING -p tcp -d 130.237.59.134 --dport 3389 -j DNAT --to-destination 192.168.122.125:3389
sudo iptables -I FORWARD -m state -d 192.168.122.1/24 --state NEW,RELATED,ESTABLISHED -j ACCEPT
```

### Saving the firewall rules

The previous commands set up the port forwarding but do not make it persistant. To do so run `sudo apt-get install iptables-persistent`. During the installation the user will be prompted to save the rules. Choose yes for both IP v4 and v6.

The following commands allow to manually save the iptable rules:

```
iptables-save > /etc/iptables/rules.v4
ip6tables-save > /etc/iptables/rules.v6
```

___
<ins>
Retrain-a-CNN-with-ssdCaffe.md
</ins>


**Source:** https://github.com/Coldmooon/SSD-on-Custom-Dataset

https://web.archive.org/web/20190711074948/https://github.com/Coldmooon/SSD-on-Custom-Dataset

Bug Report: 

* When executing the create_list.sh script, if files are not found, it may be because there are _carriage return_ and _line feed_ in the document created in windows. To fix this issue, add 2 "\r" symbols in the script as follows:

```
    img_file=$bash_dir/$dataset"_img.txt"
    cp $dataset_file $img_file
    sed -i "s/^/$name\/JPEGImages\//g" $img_file

    label_file=$bash_dir/$dataset"_label.txt"
    cp $dataset_file $label_file
    sed -i "s/^/$name\/Annotations\//g" $label_file
    sed -i "s/\r\r$/.xml/g" $label_file
```

Source: http://www.yanglajiao.com/article/10km/70144925

**WARNING:** I had to adapt the fix that this source provides by adding a second "\r"

http://web.archive.org/web/20190712080148/http://www.yanglajiao.com/article/10km/70144925


* **ImportError: No module named caffe.proto**

Fix: edit ~/.bashrc and add or modify the python path to add caffe as a Library:

`export PYTHONPATH=/home/adeye/ssdcaffe/python:$PYTHONPATH`

Source: https://github.com/weiliu89/caffe/issues/536
Source: https://github.com/BVLC/caffe/issues/263 (may be not as useful but check it just in case if the first one doesn't fix the bug)

http://web.archive.org/web/20190712084145/https://github.com/weiliu89/caffe/issues/536


* **No module named google.protobuf.internal**

Fix: `pip install protobuf`

Source: https://stackoverflow.com/questions/37666241/importing-caffe-results-in-importerror-no-module-named-google-protobuf-interna

http://web.archive.org/save/https://stackoverflow.com/questions/37666241/importing-caffe-results-in-importerror-no-module-named-google-protobuf-interna

___
<ins>
ROS-message-sizes-in-Simulink.md
</ins>


## The issue

Simulink (more precisely the Robotic systems toolbox) requires to know the size of the messages it sends to ROS.

## The simple fix

The simple fix to setting the message size is through Tool, Robot Operating System and Manage Array size.


This allows to set the size for a certain attribute of a specific message message.


The issue is that the size might not always for different occurrences of the same message type. An example is the frame_id field: "/base_link" and "/camera1" do not have the same length.


## The elaborate fix

The solution to having different sizes for the same message field can be seen on the following picture (note that only the frameId was kept to make the illustration clearer).


___
<ins>
Run-a-simulation.md
</ins>


## Linux computer

Start the manager node:

`roslaunch adeye manager_simulation.launch`

## Simulation computer
After finishing the scenario in PreScan, the model has to be built:



Then, Simulink has to be launched from the PreScan Gui:



Once Simulink finishes loading, the path needs to be the folder containing the experiment:



In that folder, a Simulink file with the same name as the experiment can be found:

After opening the Simulink model, the model has to be rebuilt to reflect the changes made:

Before starting the simulation, the connection with the ROS master must be established using the following command in Matlab:

`rosinit('Name_of_the_host_computer')`


## Stopping the simulation

To stop the simulation first click on the stop button and wait for Simulink state (indicated in the bottom left corner) to get back to ready. Then do `ctrl-c` in the terminal on the Ubuntu side.
If done the other way, the Simulink terminate phase will take longer.

## Posible error 1: Message length in Simulink
Some of the messages sent in Simulink exceed the maximum array size and have to be manually modified the first time that the simulation is going to be executed in a computer or when the length of the message changes (for example, by changing the resolution of the lidar).

The easiest way to find the messages that have to be modified is to execute the simulation and look at the error messages. In the following image, it is possible to see that the "Data"  variable inside the "sensor_msgs/Image" message has a wrong length.


The message length can be modified in _tools > Robotic Operating Sistem > Manage array sizes_.


To modify the parameters, untick *use default limits for this message types*:



The parameters that need to be changed are:

| Message type | Array property | Maximum length |
| :-: | :-: | :-: |
| sensor_msgs/Image | Data | 2073600 |
| sensor_msgs/Image | Encoding | 4 |
| std_msgs/Float32MultiArray | Data | 57600 |

## Posible error 2: Error in the intensity block from the point cloud
Sometimes, when the configuration of the point cloud sensor is modified, the block to output the intensity of the beans is generated in Simulink even if the output of the intensity was not selected in PreScan. In that case, the simulation will give an error. The way to solve this problem is to select again the intensity output in PreScan.


## Posible error 3: Simulink stays stuck on initializing
Simulink often takes time to initialize the experiment when pressing the run button. However, it sometimes stays completely stuck on that step (you can consider it stuck after waiting roughly 3 min).
If that happens, go back to Prescan and rebuild the Prescan experiment. Then, reopen the Simulink file and regenerate the compilation sheet.

If the problem is still not fixed then something is wrong with the experiment folder, it need to be reset to the latest working version from git.

___
<ins>
Run-a-test-automation-experiment.md
</ins>


The test automation related files are contained `AD-EYE_Core/AD-EYE/TA/`.

# Running a test automation scenario

SSH needs to be enabled on the Ubuntu computer. This can be done using the command `sudo service ssh start` (if this command does not work a package for SSH must be installed: `sudo apt-get install openssh-server`).
The windows computer needs to have a file containing the parameters for the SSH connection. See `AD-EYE_Core/AD-EYE/TA/Configurations/SSHConfigTemplate.csv` to have an example.

The test automation can then be ran by using the function TA defined in `AD-EYE_Core/AD-EYE/TA/TA.m`. This function requires a TAOrder file that describes what should be ran (an example can be found in `AD-EYE_Core/AD-EYE/TA/Configurations`). It can also take two optional arguments that describe the index of the first and last experiments from the TAOrdeer file that should be ran.

If the test automation is interrupted, the ROS processes might still be running on the Ubuntu computer. The following commands can be run in an Ubuntu terminal:

     rosnode kill -a
     killall -9 roscore
     killall -9 rosmaster


# General process overview

### Windows side

The concept of the test automation is to run multiple simulations in a automated way. Prescan allows test automation with or without rebuilding the Prescan experiment.

The test automation with rebuild offer more maneuverability in the parameters to tune and is therefore the one used. This allows to modify the parameters related to Prescan (such as sensors parameters for examples). Through Matlab code, the Prescan experiment is duplicated in the `Results` folder of the template experiment. It is rebuilt, its Simulink compilation sheet is regenerated and its Simulink model is modified according to the parameters. This process is done for each of the teat automation configuration (column in the TAOrder file).

Simulink constants can be modified using Matlab code before running the Simulink experiment.


### Linux side

To modify the parameters on the ROS side a set of launch files templates is used. In those templates each parameter points to a path on the ROS parameter server. From the Matlab side (`TA.m`) the wanted values are loaded on the ROS parameter server on the corresponding paths and, then, the template files are modified to replace the path by the value pointed by that path (through `AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/sh/launchTemplateModifier.sh`).

The templates are in `AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/template_launch_files` while the modified templates are in `AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/modified_launch_files`.

The ROS side is launched using `AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/sh/managerFileLaunch.sh` which starts the usual manager while setting the parameter `/test_automation` to true.


### Test automation parameters values

The values used for the test automation are defined in csv files or Excel sheets. Those files are all located in the `AD-EYE_Core/AD-EYE/TA/` folder.

|  File name | Description  | 
|---|---|
| TAOrder  |  Describes which map and which configuration files to load |
| AutowareConfig | Describes the parameters that will be placed in the ROS launch files  |
| SimulinkConfig  |  Simmulink parameters (contains the goal) |
| SSHConfig  |  Parameters to connect to the Ubunutu computer through SSH |
| TagsConfig|  Text file containing the tags for the command line call to PreScan |




# Editing a test automation scenario

Changing one of the previous files allows to modify the test automation parameters. TAOrder contains a general description of what the test automation will do while AutowareConfig and SimulinkConfig contain the values of each parameter.

To add test automation to a PreScan world or to add new variables test automation must first be activated by clicking on _Experiment_, _General Setting_ and _Test Automation_.
This menu allows to enable test automation on different actors and on their sensors.

<p align="center">
</p>

Once test automation has been activated, a label must be added. Right click on an actor and click on *Test Automation*.

<p align="center">
</p>

# Monte Carlo Sampling

A wrapper was implemented to only run TA automation with a uniformly sampled subset.
The Matlab function called `MonteCarloTA` takes as an input the TAOrder file that contains the full parameter set and samples it to generate the sampledTAOrder subset. This table containing the samples is then written as `TAOrder_Monte_Carlo.xlsx` and TA is called with that file.


___
<ins>
Running-an-OpenScenario.md
</ins>


* In `AD-EYE/OpenScenario`, open `TA_OpenSCENARIO_interface.m`.
* The OpenScenario file should be placed in `AD-EYE/OpenSCENARIO/OpenSCENARIO_experiments`
* The parameters listed in the following table should be modified to run the experiments are intended.

| Variable name | Description |
| :-: | :-: |
| EgoNameArray | Contains the name of the ego vehicle in the PreScan experiment (usually *BMW_X5_SUV_1*) |
| ScenarioExpNameArray | Contains the name of the OpenScenario that should be ran (without .xosc or path) |
| PrescanExpNameArray | Contains the name Prescan experiment that will be used as a template |
| AutowareConfigArray | Contains the name of the ROS parameters configuration template file |
| SimulinkConfigArray | Contains the name of the Simulink parameters configuration template file |
| TagsConfigArray | Contains tags that will be added to the PreScan commands to change the weather condition, for example |
| SSHConfig | Contains the name of the file that defines the SSH parameters needed for TA (path relative to `AD-EYE/TA`) |

* Running `TA_OpenSCENARIO_interface.m` will generates the OpenScenario .xosc files for all the variations and the related PreScan experiments. It will configure Test Automation and then call it to run what was specified in the original .xosc file.

## Details

`TA_OpenSCENARIO_interface.m` will create multiple Prescan experiments in the Results folder of the OpenScenario version of the template PreScan experiment (for W01_Base_Map the path would be `AD-EYE/Experiments/W01_Base_Map/OpenScenario/Results`).
Then test automation will be called on all the OpenScenraio variants and will generate runs in their `Results` folders (with our previous example, calling the Openscenario variant variant_1, the path would be `AD-EYE/Experiments/W01_Base_Map/OpenScenario/Results/Variant_1/OpenScenario/Results`).

#### Running only the OpenScenario part

* In `AD-EYE/OpenSCENARIO/Code`, run `OpenScenarioMod.m` and `API_main.m`.


The number of experiments created is accordingly to the size of the array in the main .xosc file. 

#### Running only the  TA part

* In `AD-EYE/TA` run `TACombinations.m` and `TA.m`. The length of EgoNameArray, PrescanExpNameArray and FolderExpNameArray should be equal. TACombinations.m will create a TAOrder.csv with all the combinations of experiments given in the input.
How those functions can be used can be found in the `TA_OpenSCENARIO_interface.m` file.


___
<ins>
Running-the-GUI.md
</ins>


**Launch the rosbridge server:**  
In a new terminal  
```
  roslaunch adeye_gui websocket.launch   
```
rosbridge_websocket node will start on the terminal:  
```
[INFO] [15611647574.1365610]: Rosbridge WebSocket server started on port 9090 
```

**Launch the web video server:**  
In a new terminal  
```
  rosrun web_video_server web_video_server
```
web video server node will start on the terminal: 
```
[ INFO] [1597915696.053120868]: Waiting For connections on 0.0.0.0:8080
```

**Launch the GUI(webpage):**  
In order to launch webpage, get in the directory where the html page is and then open it using a web browser.
Once the simulation starts running, refresh the page to see the output.  
HTML file:
```
 ~/AD-EYE_Core/AD-EYE/ROS_Packages/src/GUI_server/adeye_gui/gui/gui.html  
```

**About the Webpage:** 
 The gui folder consists of three major files - gui.html, gui.css, gui.js.  

**gui.js** Connection with ros, subscribing and publishing the topics for messages.  

**Connection with ros :** 

```
var ros = new ROSLIB.Ros({
                      url : 'ws://localhost:9090'
                    });

                    ros.on('connection', function() {
                      document.getElementById("status").innerHTML = "Connected";
                    });

                    ros.on('error', function(error) {
                      document.getElementById("status").innerHTML = "Error";
                    });

                    ros.on('close', function() {
                      document.getElementById("status").innerHTML = "Closed";
                    });
```

**Subscribe to a topic :** 

```
var vel_listener = new ROSLIB.Topic({
                      ros : ros,
                      name : '/vehicle_cmd',
                      messageType : 'autoware_msgs/VehicleCmd'
                    });
                    //subscribing to the topic
                    vel_listener.subscribe(function(message) {
                      --------------------
                      ---------------------
                      ---------------------
                     });
```

**Publish a topic :** 

```
var faultToggleOn = new ROSLIB.Topic({
                         ros : ros,
                         name : '/fault',
                         messageType : 'std_msgs/Int32'
                       });

                      var fautOn = new ROSLIB.Message({
                         data : 1
                       });
                    faultToggleOn.publish(faultOn);
```


**gui.html** Displaying card with various topics.
```
 <!-- card for tracked objects -->
                <div class="col-md-4 col-sm-12">
					<div class="card">
                         <div class="bcontainer">
                              <div draggable="true" class="box">
                					<h2 class="text-center">Tracked Objects</h2>
                                    <p>Tracked object: <span id="track"></span></p>
                                    <p>X: <span id="x"></span></p>
                                    <p>Y: <span id="y"></span></p>
                                    <p>Z: <span id="z"></span></p>
						    </div>
					    </div>
				    </div>
                 </div>
```
  
**gui.css** Styling the buttons and webpage. Various classes with respective properties are defined for buttons, gauge, box, etc.
```
.ratingBox{
    margin: 0 auto;
    width: 24px;
    height: 24px;
    background-color: #F00;
    border-radius: 50%;
    box-shadow: rgba(0, 0, 0, 0.2) 0 -1px 7px 1px, inset #006 0 -1px 9px, #3F8CFF 0 2px 14px;}
```


___
<ins>
_Sidebar.md
</ins>


## Home
* [Home Page](home)

## Info
* [Computers' remote access](Computers'-remote-access)  
* [Software](Software)  
* [Conventions](Conventions)  
* [Version control conventions](Version-Control)  
* [Installation](Installation)


## Execution
* [Run a simulation](Run-a-simulation)  
* [Run a test automation experiment](Run-a-test-automation-experiment)  
* [Run OpenSCENARIO](Running-an-OpenScenario)  


## Modifying the map
* [Change Starting Position and Goal](Change-Starting-Position-and-Goal)
* [Create a point cloud map](Create-a-point-cloud-map)  
* [Create a vector map](Create-a-vector-map)  


## Descriptions
* [Autonomous Driving Intelligence](Autonomous-Driving-Intelligence-(ADI))
* [Vector Mapper](Vector-Mapper)
* [Fault Injection](Fault-Injection) 
* [OpenSCENARIO](OpenSCENARIO)
* [Raw documents](Raw-documents)  
* [Known bugs and workarounds](Known-bugs-and-possible-workarounds)  

## [Other Pages](Other-Pages)



___
<ins>
Software.md
</ins>


# Software versions

The latest combination of versions that have been tested together. 

| Software | Version |
|---|---|
| Ubuntu | 16.04 |
| ROS | Kinetic: [Install ROS Kinetic](Install-ROS-Kinetic) |
| OpenCV | 2.4.10 or higher |
| CUDA | Adapted to the GPU and below 10.1 |
|QT|Qt 5.2.1 or higher |
|Autoware|Current version on included sub-repo|
|Pex data extraction|Current version on included sub-repo|
|Matlab|2019a|
| PreScan|2020.1|
|SketchUp|2019|

# Credentials

## SketchUp


    Username: naveenm@kth.se
    Password:  Mechatronics1!

## Cities skylines: steam account

    Username: naveenm123
    Password:  Mechatronics1!




___
<ins>
Startup_tasks.md
</ins>


# Windows
## Basic
Install PreScan  
Open PreScan  
Choose menu option file -> open experiment and navigate to the base world simulation pex file  
Click build experiment  
Chose menu option file -> Invoke Simulink in run mode

# Ubuntu
## Automated method
#TODO: checkout master instead of TransitionToOrg branch after merge into master  
Has not been tested extensively, but the script "Install_AD-EYE.run" in the Helper_Scripts folder should automate the steps shown below.  


## Meet Dependencies   
[Meeting depdendencies](Install_dependencies)  

## Clone to home directory
cd $HOME  
git clone URL  

## Update submodules to right version
cd $HOME/AD-EYE  
git submodule update --init --recursive  

## Build Autoware packages
cd /Autoware_Private_Fork/ros/src  
catkin_init_workspace  
cd ..  
./catkin_make_release  

## Build AD-EYE packages
cd /AD-EYE/ROS_Packages/  
catkin_init_workspace  
cd ..  
rosdep install -y --from-paths src --ignore-src --rosdistro $ROS_DISTRO  
catkin_make  

## Source the built files
cd $HOME 
nano .bashrc  
Add the following lines to .bashrc   
source /opt/ros/kinetic/setup.bash    
source $HOME/AD-EYE/AD-EYE/ROS_Packages/devel/setup.bash --extend  
source $HOME/AD-EYE/Autoware_Private_Fork/ros/devel/setup.bash --extend  


___
<ins>
Store-static-grid-map-layer-in-file.md
</ins>



This page covers the topic of creating a file containing the static object layer of a grid map.
This is useful when the experiment contains a UserLibrary Element representing the buildings and
their shapes are needed for the grid map.

_Many solutions has been tried. The first one is the one that worked fine and that has been implemented.
All other solutions are also written here._

# From pointcloud (Mapping experiment)

The solution currently implemented implies a `.csv` file containing all the values of the grid map layer
with some meta-data describing the map _(position, size, etc...)_

**This solution implies that there is ONE file for each resolution.**

## Preparation

The creation of the file starts with the mapping experiment. Some blocks needs to be present in
order to save the position of the car each time the lidar saves a `.pcd` file.

In order to do so, the frequency at which the `.pcd` files and the position are saved should be the same. \
One way to do it is the synchronize the sample time of the saving block with the frame rate of the lidar.


_It might also be possible to do it with the Prescan simulation frequency._

In the end, there should as many `.pcd` files in the `Pointcloud_Files` folder as rows in the
`scanPositions.pose` timetable.

## Creating the file

Once you have the `.pcd` files and the position stored in the `scanPositions.mat` file, you can
run the matlab script `writeStaticObjectMap.m` in the `TA` folder. \
You have to specify the resolution of the map.

**Note: The script should be run in the Mapping folder of the Experiment.** \
_So, if you run it with `F9`, add it to the path._

Finally, you just have to move the produced file in a folder named `staticObjects` next to
the `Simulation` folder.

Here is an example of results we had for the KTH map.


_The result can be improved by tweaking some parameters like the shrink factor, when extracting the
boundaries of each point cloud. Or even by skipping this step (but it will increase a lot
the computation time)._

## Loading the file

The file is automatically loaded by the GridMapCreator during the beginning of the simulation. \
If it finds that there is a _User Library Element_ in the `.pex` file, it will automatically check
the presence of a `.csv` file with the corresponding resolution in its name. If it can find it, it
will load it.

_If no file matching the right resolution is found, a error message will be printed, but the
simulation will continue. \
Also, the `.csv` file reading doesn't replace the `.pex` file reading. It is just one more step
for creating the staticObject layer._

**Note:** The `.csv` information is put into the GridMap before every objects found in the `.pex` file. \
_So any building in the Prescan Experiment will also appear in the GridMap._

### What does the script do ?

The script reads all the pointcloud files. For each of them, it only look at the ground part (points
that are at `z = 0`) and extract the external points _(Those which delimit the boundaries of the
point cloud)_.

Then, for each of these resulting point clouds, it will place them on a occupancy map and trace a
line between each point and the center of the lidar. Every cells in which the line passes through are
considered as free. Everything else is considered occupied.

After that, the values of the occupancy map are extracted and written down in a `.csv` file. \
Finally, the script write some data to help the GridMapCreator build the layer :
* The limits of the map (extremes `X` and `Y` coordinates in meters) \
_The points does not necessarily reach the border of the map. This also gives the position of
the occupancy grid in the gridMap._
* The width and the size of the following occupancy matrix \
_Some situation can occurs where calculating these values with the resolution and the map size can
lead to an off-by-one error._
* The resolution of the following occupancy matrix _(in meter/cell)_

_This raytracing method is implemented in Matlab in the `buildMap` function. But the result of this
is a occupancy grid with many different values (not binary). So the values needs to be filtered after
process._

# Other tested solutions

Other tested solutions that haven't given proper results.
These solutions didn't work with the parameters we tested.
It is possible that one of those may be working and easy to implement
but we didn't have found the correct set of parameters.

## From 3D model (.ply file)

We tried with a _ros node (https://github.com/ethz-asl/mesh_to_grid_map/)_ that can convert a `.ply` file into a gridMap layer.

Starting with a `.dae` file like in
[Create a map with real world data](Create-map-from-real-world-data.md)
It can be converted to `.ply` with tools like Sketchup or Blender.
(We used Blender in this case).

_Not sure if necessary but we removed all the visible lines in Blender before exporting._

We also tried to add a plane in Blender to make a ground. \
_In this case a `triangle mesh modifier` needs to be applied on the plane. Otherwise, the
node crashes if polygons are not triangles._

Then, it seems like only cells under a building have values. Elsewhere nothing appears
(maybe a special value like NaN or something).


**Problem:** working on 3D model implies that the grid placement should be considered
(in BOTH translation and rotation (like it should have been done in Prescan)).
But, rotation on grid map means make calculations to change cell values.
(GridMap and Occupancy map should be aligned with global frame).

_If we find a way to get the road network and the 3D model at the same time (from the same tool)
so they are both already aligned against each other. This solution might be a interesting one._

## Point cloud process with ros grid_map_pcl

The grid_map library contains a grid_map_pcl utility that can create an occupancy grid from
a point cloud. It takes every points and evaluates its height to determine if the area is safe or not.

Unfortunately, this kind of method needs a huge density point cloud. So it didn't worked for us,
or point cloud is not dense enough and the result is not consistent.


## Point cloud process with Autoware

Autoware provide a ros node that process a pointcloud to extract a occupancy map.
The node is `costmap_generator` found in the _semantics_ section of the _computing_ tab in the
_runtime_manager_.

It also didn't worked: we only had the wall footprints, not building footprints. \
It was the same king of results than the previous solution but everything except the walls was white.

## Ground point cloud projection (Matlab)

One other solution was to take only the first layer of point (on the ground) and assign for each
cell that contains a point the white value, everything else is black.

This is very likely the same method as the _grid_map_pcl_ one, so it didn't worked for the same
reason and gives more or less the same results. \
_In fact we only had the white circles and everything else was black._

## Ground point cloud to Mesh (Matlab)

We also tried to create a mesh in Matlab, hoping the mesh will stop at the building boudaries. \
But Unfortunately not at all.

_By the way, the mesh was so heavy we couldn't move the canvas._



___
<ins>
Use-python-scripts-on-bag_tools.md
</ins>


For all functions explain after you to have install a catkin worspace with bag_tools

# Function merge.py

Open a terminal, go to the location of the script and enter the command
`python merge.py inputbagfile.bag --output outputbagfile.bag --topics /tf`
you can give many input bagfile and topics.The topic /tf is an example of topic.  The name of the output bagfile is not necessary, if you don't indicate a name the name of the output bagfile will be output.


# Fonction change_frame_id.py

On one terminal run ros with the command `roscore`.
On another terminal, go to the location of your files and enter the command
`rosrun autoware_bag_tools change_frame_id.py -o outputbagfile.bag -i inputbagfile.bag -t topicname -f frameid`





___
<ins>
Vector-Mapper.md
</ins>


The vector mapper is a software that generates a vector map out of the pex file created in PreScan.
This vector map consists of a few csv files and is used by Autoware for navigation.

### Vector Mapper restrictions

To create a simulation world in PreScan the rules explained in the following link should be respected.
* [VectorMapper Rules](VectorMapper-Rules)

### Vector Mapper description

* [General Description](General-Description-VM)  
* [File by File Walkthrough](Files-Walkthrough)  

___
<ins>
VectorMapper-Rules.md
</ins>


﻿


# How to use the VectorMapper

The VectorMapper is coded in a way that brings flexibility to the maximum possible during the creation of the world/ road network. But there are some rules that need to be applied in order to have a decent representation of your simulated world under the Vector Map format. You'll find all of those rules right here.
 
## Rules relating to Road Network
If your network is closed (if there are no road section not connected on one of their side), you need to have at least one crossroad in your map. If not, for some reason, autoware doesn't work.

### Available RoadType

Every Road Type you can find on Prescan is supported by the VectorMapper.

### Roundabout

Two rules are to be taken into account in order to have roundabout in your Road Network: 

1. **Every** crosssection **must** be connected to another road **(any road type expect X crossing, Y crossing, and Roundabout)**

2. The connection between a crosssection and another road must be done so that the origin point of the connecting road is **"shared"** by the crosssection and the connecting road (see below for a visual) 


### Spiral Road

The rules are almost the same as the ones about roundabout:

1. **The end** of every spiral road **must** be connected to another road **(any road type expect X crossing, Y crossing, and Roundabout)**

2. The end of the spiral road must be connected to the **origin point** of the next road (same idea as roundabouts).

### X and Y Crossing

You can do anything you want.

### Lane Adapter Road

You can use the Lane Adapter Road the way you want.

## Rules relating to Stop Lines and Traffic Lights

### Stop Line

In order to add a Stop line in your world, **use the Road marking called "BitmapRoadMarker"** which is a white STOP road marking. 

<p>
</p>

Place that road marking where you want your stop line to be. If you want to put a stop line on a multi-lane road, **you'll have to manually put each road marking for each lane concerned by the stop line**.

You **don't have/need to put the road marking for the X and Y crossing**, because stop lines are created when the road type is created. 

Try to put your road marking **as close as** possible from the middle of your lane.  

### Traffic Lights 

When placing a Traffic Light in your world, you have to **always make sure there is a corresponding stop line** near it.

For now, Traffic Light support for multiple lanes is not fully coded (see trello for more information)



___
<ins>
Version-Control.md
</ins>


## Branching conventions

[Guide based on this link](https://web.archive.org/web/20190216174843/https://nvie.com/posts/a-successful-git-branching-model/)

#### Contribute/Edit code
 
1. `git checkout dev` switches to dev branch 
2. `git checkout -b <new-branch-name>` creates a new branch for your needs   
3. Work on the branch and push branch upstream when ready  
4. Create a pull request for the branch to be merged into `dev`


#### Branch protection
Pushes to the master and dev branch are disabled.  
All integration to `master` are done via pull requests assigned to Naveen.  
All integration to `dev` are done via pull requests assigned to Maxime.  

#### Pull requests

Before doing the pull request make sure that the feature you have implemented is functional and that it does not interfere with the platform (it does not break existing features). `W01_Base_Map` should always be functional and all the launch files should point to that map when creating the pull request.

After the pull request is created you will be able to see a diff between `dev` and the branch to be merged in `dev`. Check all the modified files and make sure that there is no unintended modification. If there is close the pull request and explain why as a comment.


## Common git commands/cheatsheet
The most common git commands are represented in the next diagram:

Some other commands can be found [here](Git_hints)

A tutorial about git can be found [Here](https://marklodato.github.io/visual-git-guide/index-en.html)


## Known possible problems

#### Error when using the git token
Be careful when copying the token, it might give an error because of the line endings. There is a button next to it to directly copy it.


## Setting up and using Git LFS

1. Download the Git LFS command line extension [here](https://git-lfs.github.com/).
2. `git lfs install`
3. `git lfs track "W10_KTH_overhaul.zip"` selects the file that LFS will manage
4. `git add .gitattributes`
5. Now add, commit and push normally

## Setting up the git hooks for automatic unzipping of the W10 models archive

Git version must be higher or equal to 2.9.

`git config core.hooksPath .githooks`

___
<ins>
Video-creation.md
</ins>


## Video template:

## Music:

https://www.youtube.com/audiolibrary/music?ar=1567183009095&nv=1

___
