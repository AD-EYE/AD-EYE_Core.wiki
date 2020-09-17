# PreScan GUI
The process of creating a point cloud map is done in Simulink, without using ROS.


To do so, a folder named mapping containing a copy of the simulation environment is created. The mapping world is identical to its simulation counterpart without the mobile actor (cars, truck, humans...).

It only contains the ego vehicle mounting the point cloud sensors that have **their output mode set in in WorldPosition**. The vehicles to follows a certain path along which it will save measurements as shown in the following picture:

[[Images/Point_cloud_1.png]]

The path should be cover as much of the map as possible. Overlaps are not an issue but unnecessarily make the point cloud map bigger. The frequency of the simulation and the speed of the ego vehicle should be set so that there is roughly one measurement each 2 or 3 meters.


# Simulink

In Simulink, the output of the sensors has to be connected with the point cloud map creator block as seen is the next image. The block assumes that four sensors are being used to map. If that were not the case, the block would have to be modified.
Make sure to set the end of the simulation in Simulink according to the time required to drive the path in PreScan.

[[Images/Point_cloud_2.png]]

The pcd files will be saved in the experiment directory.

Make sure that the pcd files are not containing only zero. This issue can happen sometimes because the point cloud sensors of Prescan output only zeros. The easy fix is to take a working ego vehicle (from the base map mapping for example) and copy-paste it.

# Merge all the PCD files (Not yet completed)

    list = dir('*pcd*.pcd');
    n = size(list);
    n = n(1);
    total_pcd = pcread(list(1).name);
    for i = 2:n
        new_pcd = pcread(list(i).name);
        total_pcd = pcmerge(total_pcd,new_pcd,0.1);
    end
    total_pcd2=pcdownsample(total_pcd,'gridAverage',0.5)
    pcshow(total_pcd2)

The first line makes a list of all the files in the current directory that contain *pcd* in their name and end with .pcd
