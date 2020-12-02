## Full frame tree (with fake localization)

<a href="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeFull.png">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeFull.png" width="1400">
</a>

## Nominal channel frames

| Frame | Description |
|-|-|
|`world`|The global frame of reference|
|`map`|The map frame is global and should be the same for the vector map and the pint cloud map.|
|`mobility`|This frame is currently unused.|
|`gps`|This frame is the one of the GNSS sensor.|
|`base_link`|Represents the car and is at the centerpoint between the two back wheels.|
|`radar`|Radar sensor frame.|
|`velodyne`|Lidar sensor frame.|
|`camera_1`|Camera 1 sensor frame.|
|`camera_2`|Camera 2 sensor frame.|
|`tl_camera`|Traffic light camera sensor frame.|

### With NDT matching

<a href="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeNominalNDT.png">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeNominalNDT.png" width="1400">
</a>


### With Fake Localization

<a href="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeNominalFakeLoc.png">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeNominalFakeLoc.png" width="1400">
</a>

## Safety channel frames

<a href="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeSafetyChannel.png">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Frames-Description/FrameTreeSafetyChannel.png" width="800">
</a>