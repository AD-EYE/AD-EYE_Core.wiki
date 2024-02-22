The idea is to view the location of car in a gridmap and detected objects as dots in the map. The object information can come from both internal sensors like LIDAR and camera or from external sources like traffic signal cameras. This will be used as a tool to help a driver to know the location of objects that are not in their field of vision.

First step in development of this functionality is to visualize a Prescan simulation as a gridmap with representing detected objects. This is done on Adeye_Core branch [feature/rviz_gridmap_view](https://github.com/AD-EYE/AD-EYE_Core/tree/feature/rviz_gridmap_view). 

The changes made in the branch are:

* Used a new rviz configuration file config_gridmap.rviz showing only gridmap (from topic /safety_planner_occmap), vector map , detected objects as centroids and their labels. The dimensions of gridmap
* 