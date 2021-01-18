# Sensor disturbances

The fault injection under the form of sensor disturbances takes place in the Simulink model.
The blocks that have a light blue color perform this task. They have a `On/Off` input (or `On/Random/Rain` for the Lidars).

<p>
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Fault-Injection/Fault_Injection_Blocks.jpg" width="400">
</p>

This input is connected to a `ROS Listen Fault Injection` block that allows to control the disturbances from ROS. The input to the `ROS Listen Fault Injection` are the default values that will be overridden if a message is received on the fault injection topics.

<p>
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Fault-Injection/ROS_Listen_Fault_Injection.jpg" width="550">
</p>

For Test Automation, to control disturbances, this default values needs to be set by the Test Automation and no message should be sent on the fault injection topics.

## Topics for disturbances control


For the following topics the message type is alway `Float64MultiArray` (http://docs.ros.org/en/jade/api/std_msgs/html/msg/Float64MultiArray.html). The content of these arrays is detailed in the next section, **Parameters arrays descriptions**.

| Sensor | Fault Injection Topic | 
|---|---|
| Lidar 1 | `/fault_injection/lidar1` |
| Lidar 2 | `/fault_injection/lidar2` |
| Lidar 3 | `/fault_injection/lidar3` |
| Lidar 4 | `/fault_injection/lidar4` |
| GNSS | `/fault_injection/gnss` |
| Camera 1 | `/fault_injection/camera1` |
| Camera 2 | `/fault_injection/camera2` |
| TL camera | `/fault_injection/tl_camera` |
| Radar | `/fault_injection/radar` |

## Parameters arrays descriptions

### Lidar

| Index | Parameter | Possible Values |
| -- | -- | -- |
| 0 | State | 0: off, 1: random, 2: rain model |
| 1 | random/range_variance | >0 | 
| 2 | random/theta_variance | >0 |
| 3 | rain_model/rain_intensity | >0 |
| 4 | rain_model/a | |
| 5 | rain_model/b | |
| 6 | rain_model/reflectivity | 0<reflectivity<1 |
| 7 | rain_model/max_range | >0 |

### GNSS

| Index | Parameter | Possible Values |
| -- | -- | -- |
| 0 | State | 0: off, 1: Gaussian noise |
| 1 | noise_variance | >0 |

### Radar

| Index | Parameter | Possible Values |
| -- | -- | -- |
| 0 | State | 0: off, 1: Gaussian noise |
| 1 | number_detection | integer, ex: 7 |
| 2 | range_variance | >0 |
| 3 | theta_variance | >0 |
| 4 | phi_variance | >0 |

### Camera

| Index | Parameter | Possible Values |
| -- | -- | -- |
| 0 | State | 0: off, 1: colored patch |
| 1 | patch/start_x | integer, less than image x dimension |
| 2 | path/start_y | integer, less than image y dimension |
| 3 | patch/size_x | integer, less than image x dimension - start_x |
| 4 | patch/size_y | integer, less than image y dimension - start_y |
| 5 | patch/R | integer, <255 |
| 6 | patch/G | integer, <255 |
| 7 | patch/B | integer, <255 |
# Killing nodes