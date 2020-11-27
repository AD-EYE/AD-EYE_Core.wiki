# PreScan GUI

The process of creating a point cloud map is done in Simulink on windows computer, without using ROS on Ubuntu. We will make the ego vehicle follow a predefined trajectory for the mapping, thus not needing the autonomous driving intelligence and ROS.

To create a point cloud map, open the respective world pex file from the within PreScan (eg:`C:\Users\adeye\AD-EYE_Core\AD-EYE\Experiments\W06_Tiny_Town\Simulation\W06_Tiny_Town.pex`) select the option `save experiment as` and leave the options for name and location as is.
A folder will be created in the respective world folder (eg:`C:\Users\adeye\AD-EYE_Core\AD-EYE\Experiments\W06_Tiny_Town`) with the same name as (eg:`W06_Tiny_Town`).
Then remove the existing mapping folder and rename the newly created folder(W06_Tiny_Town) as mapping folder.

The mapping world must identical to its simulation counterpart without the mobile actor (cars, truck, humans...).
Open it in PreScan and remove all the moving actors (this can be done by selecting them in the experiment components list under the actors category and pressing the delete key).

Under the actors look for the ego vehicle (Eg: In this case BMW_X5_SUV_1). In the sensor section, remove all the sensors but the Pointcloud ones. 


The Pointcloud sensors must have their output modes set to **WorldPosition**. To do this right click on the PointCloud sensor and open the oject configuration. 

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Create-a-point-cloud-map/object_configuration.png" width="400">
</p>
The following windows should appear and the World position mode can be selected in the Basic tab:

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Create-a-point-cloud-map/world_position.png" width="600">
</p>

Click ok and make sure that in the property editor on the right side the field Angle is set to False as in the following picture.

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Create-a-point-cloud-map/property_editor.png" width="300">
</p>



The vehicles should follows a path along which it will save measurements as shown in the following picture:

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Create-a-point-cloud-map/Point_cloud_1.png" width="600">
</p>

The path should be cover as much of the map as possible. Overlaps are not an issue but unnecessarily make the point cloud map bigger. The frequency of the simulation and the speed of the ego vehicle should be set so that there is roughly one measurement each 5 meters.


# Simulink

In Simulink, the output of the sensors has to be connected with the point cloud map creator block as seen is the next image. The block assumes that four sensors are being used to map. If that were not the case, the block would have to be modified.
Make sure to set the end of the simulation in Simulink according to the time required to drive the path in PreScan.

[[Images/Create-a-point-cloud-map/Point_cloud_2.png]]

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
