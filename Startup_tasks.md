# Ubuntu
## Meet Dependencies   
[Meeting dependencies](https://gits-15.sys.kth.se/naveenm/AD-EYE-WASP/wiki/Install_dependencies)  

## Clone to home directory
cd $HOME  
git clone URL  

## Update submodules to right version
cd $HOME/AD-EYE-WASP  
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
rosdep install -y --from-paths src --ignore-src --rosdistro $ROS_DISTRO  
catkin_make  

## Source the built files
cd $HOME 
nano .bashrc  
Add the following lines to .bashrc   
source /opt/ros/kinetic/setup.bash    
source /home/<USERNAME>/AD-EYE-WASP/AD-EYE/ROS_Packages/devel/setup.bash --extend  
source /home/<USERNAME>/AD-EYE-WASP/Autoware_Private_Fork/ros/devel/setup.bash --extend  
