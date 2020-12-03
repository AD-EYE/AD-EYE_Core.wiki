## Full frame tree (with fake localization)

<a href="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeFull.png">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeFull.png" width="1400">
</a>

## Nominal channel frames

| Frame | Description |
|-|-|
|`world`|The global frame of reference|
|`map`|A global used for the vector map and the pint cloud map.|
|`mobility`|This frame is currently unused.|
|`gps`|This frame is the one of the GNSS sensor.|
|`base_link`|Car's frame positioned at the centerpoint between the two back wheels.|
|`radar`|Radar sensor frame.|
|`velodyne`|Lidar sensor frame.|
|`camera_1`|Camera 1 sensor frame.|
|`camera_2`|Camera 2 sensor frame.|
|`tl_camera`|Traffic light camera sensor frame.|

### With NDT matching
Whith `ndt_matching` localization the `base_link` frame is connected to the `map` frame by the `/ndt_matching` node.
<a href="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeNominalNDT.png">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeNominalNDT.png" width="1400">
</a>


### With Fake Localization
Whith `fake localization` the `base_link` frame is connected to the `gps` frame by the `/gps_to_base_link` node defined in the `my_fake_localization.launch` file.
<a href="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeNominalFakeLoc.png">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeNominalFakeLoc.png" width="1400">
</a>

## Safety channel frames

The safety channel defines two frames descried in the table below.

| Frame | Description |
|-|-|
|`SSMP_map`|A global frame used for safety channel grid map.|
|`SSMP_base_link`|The car frame according the the safety channel.|

<a href="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeSafetyChannel.png">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeSafetyChannel.png" width="800">
</a>