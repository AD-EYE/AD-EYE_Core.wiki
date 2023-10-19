
```
Starting >>> op_simu
--- stderr: object_map
CMake Warning at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:76 (find_package):
  Could not find a package configuration file provided by "grid_map_ros" with
  any of the following names:

    grid_map_rosConfig.cmake
    grid_map_ros-config.cmake

  Add the installation prefix of "grid_map_ros" to CMAKE_PREFIX_PATH or set
  "grid_map_ros_DIR" to a directory containing one of the above files.  If
  "grid_map_ros" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:11 (find_package)


CMake Error at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:83 (find_package):
  Could not find a package configuration file provided by "grid_map_ros" with
  any of the following names:

    grid_map_rosConfig.cmake
    grid_map_ros-config.cmake

  Add the installation prefix of "grid_map_ros" to CMAKE_PREFIX_PATH or set
  "grid_map_ros_DIR" to a directory containing one of the above files.  If
  "grid_map_ros" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:11 (find_package)


---
Failed   <<< object_map [9.72s, exited with code 1]
--- stderr: autoware_bag_tools
CMake Warning at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:76 (find_package):
  Could not find a package configuration file provided by "nmea_msgs" with
  any of the following names:

    nmea_msgsConfig.cmake
    nmea_msgs-config.cmake

  Add the installation prefix of "nmea_msgs" to CMAKE_PREFIX_PATH or set
  "nmea_msgs_DIR" to a directory containing one of the above files.  If
  "nmea_msgs" provides a separate development package or SDK, be sure it has
  been installed.
Call Stack (most recent call first):
  CMakeLists.txt:4 (find_package)


CMake Error at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:83 (find_package):
  Could not find a package configuration file provided by "nmea_msgs" with
  any of the following names:

    nmea_msgsConfig.cmake
    nmea_msgs-config.cmake

  Add the installation prefix of "nmea_msgs" to CMAKE_PREFIX_PATH or set
  "nmea_msgs_DIR" to a directory containing one of the above files.  If
  "nmea_msgs" provides a separate development package or SDK, be sure it has
  been installed.
Call Stack (most recent call first):
  CMakeLists.txt:4 (find_package)


---
Failed   <<< autoware_bag_tools [9.69s, exited with code 1]
Aborted  <<< op_simu [9.25s]
Aborted  <<< libvectormap [20.2s]
Aborted  <<< waypoint_follower [7min 16s]
Aborted  <<< imm_ukf_pda_track [4min 25s]

Summary: 26 packages finished [13min 6s]
  2 packages failed: autoware_bag_tools object_map
  4 packages aborted: imm_ukf_pda_track libvectormap op_simu waypoint_follower
  10 packages had stderr output: astar_search autoware_bag_tools kitti_player map_file ndt_cpu ndt_gpu object_map pcl_omp_registration vector_map_server waypoint_follower
  74 packages not processed
```

## Fix
The following command was executed: `sudo apt-get -y install ros-kinetic-costmap-2d ros-kinetic-navigation ros-kinetic-grid-map` which installs the required ros packages mentioned in the error statement. End up doing `sudo apt-get install ros-kinetic-nmea-msgs`, which is the dependency missing. The grid-map package was installed with the previous command.