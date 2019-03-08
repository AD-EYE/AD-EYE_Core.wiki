## Basic module versions
[Information about module versions](Information-about-versions)

## Install dependencies: AD-EYE

Costmap2d

`sudo apt-get install ros-kinetic-costmap-2d`

Navigation

`sudo apt-get install ros-kinetic-navigation`

Gridmap

`sudo apt-get install ros-kinetic-grid-map`

## Install dependencies: Autoware

### Package dependencies
`sudo apt-get install -y python-catkin-pkg python-rosdep python-wstool ros-$ROS_DISTRO-catkin libmosquitto-dev`  
### Generic dependencies
The gksu application allows the use of graphical applications with super user privileges.   
Needed only for use of autoware runtime manager.   
`sudo apt-get install gksu`

Web archive: https://web.archive.org/web/20180914084339/https://github.com/CPFL/Autoware/wiki/Source-Build

## Install dependencies: Pex_Data_Extraction
[Pex Extraction sub-module dependencies](Install-VectorMapper)