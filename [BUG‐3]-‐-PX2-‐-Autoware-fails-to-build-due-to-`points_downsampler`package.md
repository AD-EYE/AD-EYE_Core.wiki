```
(...)

Starting >>> obj_db
--- stderr: mqtt_socket
'libmosquitto-dev' is not installed. 'mqtt_sender' and 'mqtt_receiver' will not be built.
---
Finished <<< mqtt_socket [1min 22s]
Starting >>> pixel_cloud_fusion
--- stderr: waypoint_planner
In file included from /home/adeye/AD-EYE_Core/autoware.ai/src/autoware/core_planning/waypoint_planner/src/velocity_set/velocity_set_info.cpp:17:0:
/home/adeye/AD-EYE_Core/autoware.ai/src/autoware/core_planning/waypoint_planner/src/velocity_set/../../src/velocity_set/velocity_set_info.h: In constructor ‘VelocitySetInfo::VelocitySetInfo()’:
/home/adeye/AD-EYE_Core/autoware.ai/src/autoware/core_planning/waypoint_planner/src/velocity_set/../../src/velocity_set/velocity_set_info.h:53:8: warning: ‘VelocitySetInfo::set_pose_’ will be initialized after [-Wreorder]
   bool set_pose_;
        ^
/home/adeye/AD-EYE_Core/autoware.ai/src/autoware/core_planning/waypoint_planner/src/velocity_set/../../src/velocity_set/velocity_set_info.h:45:7: warning:   ‘int VelocitySetInfo::wpidx_detectionResultByOtherNodes_’ [-Wreorder]
   int wpidx_detectionResultByOtherNodes_; // waypoints index@finalwaypoints
       ^
/home/adeye/AD-EYE_Core/autoware.ai/src/autoware/core_planning/waypoint_planner/src/velocity_set/velocity_set_info.cpp:27:1: warning:   when initialized here [-Wreorder]
 VelocitySetInfo::VelocitySetInfo()
 ^
In file included from /home/adeye/AD-EYE_Core/autoware.ai/src/autoware/core_planning/waypoint_planner/src/astar_avoid/astar_avoid.cpp:17:0:
/home/adeye/AD-EYE_Core/autoware.ai/src/autoware/core_planning/waypoint_planner/include/waypoint_planner/astar_avoid/astar_avoid.h: In constructor ‘AstarAvoid::AstarAvoid()’:
/home/adeye/AD-EYE_Core/autoware.ai/src/autoware/core_planning/waypoint_planner/include/waypoint_planner/astar_avoid/astar_avoid.h:104:8: warning: ‘AstarAvoid::closest_waypoint_initialized_’ will be initialized after [-Wreorder]
   bool closest_waypoint_initialized_;
        ^
/home/adeye/AD-EYE_Core/autoware.ai/src/autoware/core_planning/waypoint_planner/include/waypoint_planner/astar_avoid/astar_avoid.h:87:8: warning:   ‘bool AstarAvoid::terminate_thread_’ [-Wreorder]
   bool terminate_thread_;
        ^
/home/adeye/AD-EYE_Core/autoware.ai/src/autoware/core_planning/waypoint_planner/src/astar_avoid/astar_avoid.cpp:19:1: warning:   when initialized here [-Wreorder]
 AstarAvoid::AstarAvoid()
 ^
---
Finished <<< waypoint_planner [4min 4s]
Starting >>> points_downsampler
--- stderr: points_downsampler
CMake Warning at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:76 (find_package):
  Could not find a package configuration file provided by
  "velodyne_pointcloud" with any of the following names:

    velodyne_pointcloudConfig.cmake
    velodyne_pointcloud-config.cmake

  Add the installation prefix of "velodyne_pointcloud" to CMAKE_PREFIX_PATH
  or set "velodyne_pointcloud_DIR" to a directory containing one of the above
  files.  If "velodyne_pointcloud" provides a separate development package or
  SDK, be sure it has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:8 (find_package)


CMake Error at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:83 (find_package):
  Could not find a package configuration file provided by
  "velodyne_pointcloud" with any of the following names:

    velodyne_pointcloudConfig.cmake
    velodyne_pointcloud-config.cmake

  Add the installation prefix of "velodyne_pointcloud" to CMAKE_PREFIX_PATH
  or set "velodyne_pointcloud_DIR" to a directory containing one of the above
  files.  If "velodyne_pointcloud" provides a separate development package or
  SDK, be sure it has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:8 (find_package)


---
Failed   <<< points_downsampler [12.5s, exited with code 1]
Aborted  <<< lidar_shape_estimation [6min 49s]
Aborted  <<< obj_db [1min 30s]
Aborted  <<< pixel_cloud_fusion [2min 37s]
Aborted  <<< multi_lidar_calibrator [3min 10s]
Aborted  <<< map_tools [5min 51s]

Summary: 65 packages finished [28min 58s]
  1 package failed: points_downsampler
  5 packages aborted: lidar_shape_estimation map_tools multi_lidar_calibrator obj_db pixel_cloud_fusion
  21 packages had stderr output: astar_search autoware_camera_lidar_calibrator autoware_connector data_preprocessor gazebo_world_description kitti_player lidar_apollo_cnn_seg_detect lidar_point_pillars lidar_shape_estimation map_file mqtt_socket ndt_cpu ndt_gpu object_map op_ros_helpers pcl_omp_registration pixel_cloud_fusion points_downsampler vector_map_server waypoint_follower waypoint_planner
  35 packages not processed

```

## Fix
The package `velodyne-pointcloud` was missing. This was installed via `sudo apt-get -y install ros-kinetic-velodyne-pointcloud`


