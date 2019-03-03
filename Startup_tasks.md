## Meet Dependencies 
[Meeting dependencies](https://gits-15.sys.kth.se/naveenm/AD-EYE-WASP/wiki/Install_dependencies)

## Clone to home directory
git clone URL

## Update submodules to right version
cd to repo root directory
git submodule update --init --recursive

## Build Autoware packages
cd /Autoware_Private_Fork/ros
catkin_init_workspace
cd ..
./catkin_make_release

## Build AD-EYE packages
cd /AD-EYE/ROS_Packages/
catkin_init_workspace
cd ..
catkin_make

