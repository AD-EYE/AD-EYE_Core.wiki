## Sensor disturbances

The fault injection under the form of sensor disturbances takes place in the Simulink model.
The blocks that have a light blue color perform this task. They have a `On/Off` input (or `On/Random/Rain` for the Lidars).

<p>
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Fault-Injection/Fault_Injection_Blocks.jpg" width="400">
</p>

This input is connected to a `ROS Listen Fault Injection` block that allows to control the disturbances from ROS. The input to the `ROS Listen Fault Injection` is the default value that will be overridden if a message is received on the fault injection topics.

<p>
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Fault-Injection/ROS_Listen_Fault_Injection.jpg" width="550">
</p>

For Test Automation, to control disturbances, this default value needs to be set by the Test Automation and no message should be sent on the fault injection topics.


| Sensor | Fault Injection Topic | Values |
|---|---|---|
| Lidar 1 | `/fault_injection/lidar1` | 0: off, 1: random, 2: rain |
| Lidar 2 | `/fault_injection/lidar2` | 0: off, 1: random, 2: rain |
| Lidar 3 | `/fault_injection/lidar3` | 0: off, 1: random, 2: rain |
| Lidar 4 | `/fault_injection/lidar4` | 0: off, 1: random, 2: rain |
| GNSS | `/fault_injection/gnss` | 0: off, 1: gaussian |
| Camera 1 | `/fault_injection/camera1` | 0: off, 1: black patch |
| Camera 2 | `/fault_injection/camera2` | 0: off, 1: black patch |
| TL camera | `/fault_injection/tl_camera` | 0: off, 1: black patch |
| Radar | `/fault_injection/radar` | 0: off, 1: on |

## Killing nodes