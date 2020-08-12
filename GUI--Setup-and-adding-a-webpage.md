# **Setup:**
1. Start by going into the workspace of the project.  
~/AD-EYE_Core/AD-EYE/ROS_Packages/src

2. Create a package named **robot_gui_bridge** that depends on rosbridge_server.  
catkin create pkg robot_gui_bridge --catkin-deps rosbridge_server  
(if you are not using catkin tools you can use the command **catkin_create_pkg robot_gui_bridge** rosbridge_server).  

3. Use rosdep to install all the required dependencies.  
~/AD-EYE_Core/AD-EYE/ROS_Packages  
rosdep install --from-paths src --ignore-src -r -y  
(Alternatively,Install the package manually using a command **apt-get install ros-melodic-rosbridge-server** ). 
4. Adding mpeg server for image stream.  
cd /AD-EYE_Core/AD-EYE/ROS_Packages/src  
git clone https://github.com/RobotWebTools/mjpeg_server.git  
cd ../  
catkin_make install  

# **Launch File and Test:**  
Adding a launch file  
~/AD-EYE_Core/AD-EYE/ROS_Packages/src/robot_gui_bridge/launch  
~/AD-EYE_Core/AD-EYE/ROS_Packages/src/src/robot_gui_bridge/launch/websocket.launch  

Contents of this file: 
``` 
<launch> 
  <include file="$(find rosbridge_server)/launch/rosbridge_websocket.launch"/>
</launch>
```
Test:  
~/AD-EYE_Core/AD-EYE/ROS_Packages  
catkin build # or catkin_make  
source devel/setup.bash  
roslaunch robot_gui_bridge websocket.launch  

rosbridge_websocket node will start on the terminal:  
[INFO] [1561100304.196110]: Rosbridge WebSocket server started on port 9090  

Webpage:  
To add a webpage to the project and connect it to ROS.  
Create a file ~/AD-EYE_Core/AD-EYE/ROS_Packages/src/robot_gui_bridge/gui/gui.html  

 
