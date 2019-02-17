# Install dependencies

Costmap2d

`sudo apt-get install ros-kinetic-costmap-2d`

Navigation

`sudo apt-get install ros-kinetic-navigation`

Gridmap

`sudo apt-get install ros-kinetic-grid-map`

# Copy the necessary files
Copy the folders "Adeye" and "safe_stop" to ~/ros/src

# Install
`cd ~/ros`

`catkin_make`

# Automatically add the bash file
Add the following line to the ~/bashrc file:

"source ~/Autoware/ros/devel/setup.bash --extend"

# In case of error
Check the executable permissions of the files in a folder with the following command:

`ls`

Add executable permissions with the following command:

`chmod +x *`