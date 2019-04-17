# PreScan GUI
The process of creating a point cloud map is done in Simulink, without using ROS.

The process requires a car mounting the point cloud sensors following a certain path as shown in the following picture:

[[Images/Point_cloud_1.png]]

# Simulink

In Simulink, the output of the sensors has to be connected with the point cloud map creator block as seen is the next image. The block assumes that four sensors are been used to map. If that were not the case, the block would have to be modified.
Make sure to set the end of the simulation in Simulink according to the time required to drive the path in PreScan.

[[Images/Point_cloud_2.png]]

The pcd files will be saved in the experiment directory.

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
