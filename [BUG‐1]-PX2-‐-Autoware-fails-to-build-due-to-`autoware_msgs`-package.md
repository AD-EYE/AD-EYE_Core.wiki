The bug is stated below:

```
adeye@tegra-ubuntu:~/AD-EYE_Core/autoware.ai$ AUTOWARE_COMPILE_WITH_CUDA=1 colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release
Starting >>> autoware_build_flags
Starting >>> autoware_msgs
Starting >>> vector_map_msgs
Starting >>> autoware_config_msgs
Starting >>> tablet_socket_msgs
Starting >>> autoware_system_msgs
--- stderr: autoware_msgs
CMake Warning at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:76 (find_package):
  Could not find a package configuration file provided by
  "jsk_recognition_msgs" with any of the following names:

    jsk_recognition_msgsConfig.cmake
    jsk_recognition_msgs-config.cmake

  Add the installation prefix of "jsk_recognition_msgs" to CMAKE_PREFIX_PATH
  or set "jsk_recognition_msgs_DIR" to a directory containing one of the
  above files.  If "jsk_recognition_msgs" provides a separate development
  package or SDK, be sure it has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:4 (find_package)


CMake Error at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:83 (find_package):
  Could not find a package configuration file provided by
  "jsk_recognition_msgs" with any of the following names:

    jsk_recognition_msgsConfig.cmake
    jsk_recognition_msgs-config.cmake

  Add the installation prefix of "jsk_recognition_msgs" to CMAKE_PREFIX_PATH
  or set "jsk_recognition_msgs_DIR" to a directory containing one of the
  above files.  If "jsk_recognition_msgs" provides a separate development
  package or SDK, be sure it has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:4 (find_package)


---
Failed   <<< autoware_msgs [6.66s, exited with code 1]
Aborted  <<< autoware_build_flags [6.75s]
Aborted  <<< tablet_socket_msgs [7.64s]
Aborted  <<< autoware_system_msgs [7.88s]
Aborted  <<< autoware_config_msgs [8.18s]
Aborted  <<< vector_map_msgs [8.78s]

Summary: 0 packages finished [12.0s]
  1 package failed: autoware_msgs
  5 packages aborted: autoware_build_flags autoware_config_msgs autoware_system_msgs tablet_socket_msgs vector_map_msgs
  1 package had stderr output: autoware_msgs
  100 packages not processed
```
## Fix
First solution tried was to install `ros-kinetic-jsk-rviz-plugins` but it did was not possible, because it has unmet dependencies.

Most of the ros packages were not correctly installed when using the command `sudo apt-get install ros-kinetic-desktop-full`. This happens because the`libssl-dev` library was not downgraded to the required version. The instructions are actually stated in the Wiki. 

 Now it should be solved, since the package `ros-kinetic-jsk-rviz-plugins` was still missing. So it was installed via `sudo apt-get install ros-kinetic-jsk-rviz-plugins`