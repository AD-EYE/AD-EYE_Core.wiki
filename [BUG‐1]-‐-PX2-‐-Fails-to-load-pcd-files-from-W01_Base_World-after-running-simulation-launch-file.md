```
adeye@tegra-ubuntu:~/AD-EYE_Core$ roslaunch adeye manager_simulation.launch
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9176.log
Checking log directory for disk usage. This may take awhile.
Press Ctrl-C to interrupt
Done checking log file disk usage. Usage is <1GB.

started roslaunch server http://tegra-ubuntu:43475/

SUMMARY
========

PARAMETERS
 * /rosdistro: kinetic
 * /rosversion: 1.12.17
 * /use_sim_time: True

NODES
  /
    manager (adeye/manager.py)

auto-starting new master
process[master]: started with pid [9187]
ROS_MASTER_URI=http://localhost:11311

setting /run_id to 35fef9fa-abb9-11ed-9c32-00044bc46fae
process[rosout-1]: started with pid [9200]
started core service [/rosout]
process[manager-2]: started with pid [9203]
[INFO] [1676304751.697759, 0.000000]: ADEYE Manager: Started
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
started roslaunch server http://tegra-ubuntu:36927/

SUMMARY
========

PARAMETERS
 * /map_voxel_grid_filter/latch: True
 * /map_voxel_grid_filter/output_log: False
 * /map_voxel_grid_filter/points_topic: points_map_full
 * /rosdistro: kinetic
 * /rosversion: 1.12.17

NODES
  /
    config_voxel_grid_filter_rostopic (rostopic/rostopic)
    map_voxel_grid_filter (points_downsampler/voxel_grid_filter)
    points_map_loader (map_file/points_map_loader)
    vector_map_loader (map_file/vector_map_loader)
    world_to_map (tf/static_transform_publisher)

ROS_MASTER_URI=http://localhost:11311
process[world_to_map-1]: started with pid [9277]
process[points_map_loader-2]: started with pid [9278]
process[config_voxel_grid_filter_rostopic-3]: started with pid [9296]
process[map_voxel_grid_filter-4]: started with pid [9297]
process[vector_map_loader-5]: started with pid [9298]
[INFO] [1676304756.167730, 0.000000]: /manager: Started feature - Map
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10530109.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10220632.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10249651.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10433727.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd1079127.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10443084.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10713829.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10351202.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10254379.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd1051873.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10355871.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10544217.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10616924.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10728698.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10235152.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd1062886.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10447932.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10419680.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10332293.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10259129.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10438413.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10520637.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd1056494.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10636070.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10558250.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10621662.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10659654.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10612315.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10723992.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10548890.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10515886.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10336912.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd1038486.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10313361.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10230505.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10240113.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10429008.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10452598.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10323034.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10645527.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd1033803.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd1067603.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10534938.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10650247.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10410156.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10327646.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10346411.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10318372.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd104865.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10631333.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10539557.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10511137.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10553569.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10718989.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10244843.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10341596.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10733346.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd1074373.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10640760.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10626658.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd1045477.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10424289.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10525403.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10654924.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10225742.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10414885.pcd
[pcl::PCDReader::readHeader] No points to read
load failed /home/adeye/AD-EYE_Core/AD-EYE/ROS_Packages/src/AD-EYE/../../../../AD-EYE/Experiments/W01_Base_World/Pointcloud_Files/pcd10457238.pcd
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
started roslaunch server http://tegra-ubuntu:36197/

SUMMARY
========

PARAMETERS
 * /rosdistro: kinetic
 * /rosversion: 1.12.17

NODES
  /
    controlSwitch (adeye/controlSwitch)

ROS_MASTER_URI=http://localhost:11311
process[controlSwitch-6]: started with pid [9496]
[INFO] [1676304765.757455, 0.000000]: /manager: Started feature - Switch
... logging to /home/adeye/.ros/log/35fef9fa-abb9-11ed-9c32-00044bc46fae/roslaunch-tegra-ubuntu-9203.log
started roslaunch server http://tegra-ubuntu:44327/

SUMMARY
========

PARAMETERS
 * /rosdistro: kinetic
 * /rosversion: 1.12.17

NODES
  /
    rviz (rviz/rviz)

ROS_MASTER_URI=http://localhost:11311
process[rviz-7]: started with pid [9547]
[INFO] [1676304767.383980, 0.000000]: /manager: Started feature - Rviz

```
## Fix
Follow the steps bellow:
1. Download `git lfs` from here: https://github.com/git-lfs/git-lfs/releases  for arm64 architecture
2. `tar -xf git-lfs-linux-arm64-vx.x.x.tar.gz`
3.` cd git-lfs-vx.x.x`
4. `sudo ./install.sh`
5. Go go the AD-EYE_Core repo
6. `git lfs install`
7. `git lfs pull` (you might need to introduce the github credentials)
