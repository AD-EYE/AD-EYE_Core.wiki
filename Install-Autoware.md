# Requirements
* ROS kinetic (Ubuntu 16.04)
* OpenCV 2.4.10 or higher
* Qt 5.2.1 or higher
* CUDA (optional)
# Install system dependencies for Ubuntu 16.04 Kinetic
`sudo apt-get update`

`sudo apt-get install -y python-catkin-pkg python-rosdep python-wstool ros-$ROS_DISTRO-catkin libmosquitto-dev`
# How to build
## 1. Clone the repository

`cd $HOME`

`git clone https://github.com/CPFL/Autoware.git --recurse-submodules`

## 2. Initialize the workspace, let rosdep to install the missing dependencies and compile.

`cd ~/Autoware/ros/src`

`catkin_init_workspace`

`cd ../`

`rosdep install -y --from-paths src --ignore-src --rosdistro $ROS_DISTRO`

`./catkin_make_release`

# Install gksu
The gksu application lets you run Nautilus as a different user which means you will have access to the files and folders that are currently greyed out. To install it use the next command:

`sudo apt-get install gksu`
# How to start
`cd $HOME/Autoware/ros`

`./run`

# Add Autoware folder to the source automatically
Open the bashrc file: ~/.bashrc

Add the following line: `source ~/Autoware/ros/devel/setup.bash`

# Source
Original source: https://github.com/CPFL/Autoware/wiki/Source-Build

Web archive: https://web.archive.org/web/20180914084339/https://github.com/CPFL/Autoware/wiki/Source-Build
