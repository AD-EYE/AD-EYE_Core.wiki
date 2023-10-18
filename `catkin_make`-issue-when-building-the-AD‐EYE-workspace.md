We have the following error with catkin_make when building the ROS workspace inside AD-EYE workspace (right after installing autoware):

```
adeye@adeye:~/AD-EYE_Core/AD-EYE/ROS_Packages$ catkin_make
Base path: /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages
Source space: /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src
Build space: /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/build
Devel space: /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/devel
Install space: /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/install
####
#### Running command: "cmake /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src -DCATKIN_DEVEL_PREFIX=/home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/devel -DCMAKE_INSTALL_PREFIX=/home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/install -G Unix Makefiles" in "/home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/build"
####
-- Using CATKIN_DEVEL_PREFIX: /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/devel
-- Using CMAKE_PREFIX_PATH: /opt/ros/kinetic
-- This workspace overlays: /opt/ros/kinetic
-- Found PythonInterp: /usr/bin/python2 (found suitable version "2.7.12", minimum required is "2") 
-- Using PYTHON_EXECUTABLE: /usr/bin/python2
-- Using Debian Python package layout
-- Using empy: /usr/bin/empy
-- Using CATKIN_ENABLE_TESTING: ON
-- Call enable_testing()
-- Using CATKIN_TEST_RESULTS_DIR: /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/build/test_results
-- Found gtest sources under '/usr/src/gmock': gtests will be built
-- Found gmock sources under '/usr/src/gmock': gmock will be built
-- Found PythonInterp: /usr/bin/python2 (found version "2.7.12") 
-- Using Python nosetests: /usr/bin/nosetests-2.7
-- catkin 0.7.29
-- BUILD_SHARED_LIBS is on
-- BUILD_SHARED_LIBS is on
-- ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-- ~~  traversing 9 packages in topological order:
-- ~~  - adeye_msgs
-- ~~  - rcv_common_msgs
-- ~~  - adeye_scenario_managers
-- ~~  - adeye_gui
-- ~~  - cpp_utils
-- ~~  - adeye_utils
-- ~~  - planner_utils
-- ~~  - adeye
-- ~~  - ss_trajplanner
-- ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-- +++ processing catkin package: 'adeye_msgs'
-- ==> add_subdirectory(adeye_msgs)
-- Using these message generators: gencpp;geneus;genlisp;gennodejs;genpy
-- adeye_msgs: 2 messages, 0 services
-- +++ processing catkin package: 'rcv_common_msgs'
-- ==> add_subdirectory(Safe_Stop_Planner/rcv_common_msgs)
-- Using these message generators: gencpp;geneus;genlisp;gennodejs;genpy
-- rcv_common_msgs: 6 messages, 0 services
-- +++ processing catkin package: 'adeye_scenario_managers'
-- ==> add_subdirectory(AD-EYE_scenario_managers)
CMake Warning at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:76 (find_package):
  Could not find a package configuration file provided by "autoware_msgs"
  with any of the following names:

    autoware_msgsConfig.cmake
    autoware_msgs-config.cmake

  Add the installation prefix of "autoware_msgs" to CMAKE_PREFIX_PATH or set
  "autoware_msgs_DIR" to a directory containing one of the above files.  If
  "autoware_msgs" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  AD-EYE_scenario_managers/CMakeLists.txt:7 (find_package)


-- Could not find the required component 'autoware_msgs'. The following CMake error indicates that you either need to install the package with the same name or change your environment so that it can be found.
CMake Error at /opt/ros/kinetic/share/catkin/cmake/catkinConfig.cmake:83 (find_package):
  Could not find a package configuration file provided by "autoware_msgs"
  with any of the following names:

    autoware_msgsConfig.cmake
    autoware_msgs-config.cmake

  Add the installation prefix of "autoware_msgs" to CMAKE_PREFIX_PATH or set
  "autoware_msgs_DIR" to a directory containing one of the above files.  If
  "autoware_msgs" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  AD-EYE_scenario_managers/CMakeLists.txt:7 (find_package)


-- Configuring incomplete, errors occurred!
See also "/home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/build/CMakeFiles/CMakeOutput.log".
See also "/home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/build/CMakeFiles/CMakeError.log".
Invoking "cmake" failed
```

## Fix

The bashrc file was not properly sourced, in fact, when sourcing the environment variables of the ROS installation, it was deleting the source of the autoware workspace:

```
# source ROS environment variables
source /opt/ros/kinetic/setup.bash

# source autoware workspace
source /home/adeye/AD-EYE_Core/autoware.ai/install/setup.bash --extend

# source AD-EYE workspace
source $HOME/AD-EYE_Core/AD-EYE/ROS_Packages/devel/setup.bash --extend
```
NOTE: `-- extend` makes sure that the environment variables from the previous source are not overwritten / deleted (if they come from 2 different workspaces. Check this explanation: [Ros commands no longer working after source catkin_ws/devel/setup.bash - ROS Answers: Open Source Q&A Forum](https://answers.ros.org/question/349276/ros-commands-no-longer-working-after-source-catkin_wsdevelsetupbash/?answer=349290#post-id-349290) )
