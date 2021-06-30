## On Simulation Computer (Windows)

### To change starting point:

Open PreScan GUI and open a PreScan simulation world (for example: W01_BASE_Map --> Simulation --> W01_BASE_Map.pex)

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Change-Starting-Position-and-Goal/PreScan_changePosition.png" width="500">
</p>

To change the starting position, drag and drop the ego vehicle to the desired position.

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Change-Starting-Position-and-Goal/PreScan_newPosition.png" width="500">
</p>


### To change the goal:

Open the Simulink model and double click on the ego vehicle.

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Change-Starting-Position-and-Goal/PreScan_mainCar.png" width="500">
</p>

Change Coordinates of the inputs to the `ROS Send Goal` block.

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Change-Starting-Position-and-Goal/PreScan_changeCordinates.png" width="500">
</p>

To get the quaternions, check the following [website](https://quaternions.online/). On PreScan GUI, the x axis is to the right, the y axis is up and the z axis is coming out of the screen. To set the car's orientation only the Euler angle around z has should be non zero.

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Change-Starting-Position-and-Goal/PreScan_quaternions.png" width="500">
</p>


## Make the new car move following a predefined trajectory (read the PreScan manual about path and trajectories.

### To add a car:

Select a new car from the left side (Library Elements) and Place it on the Build Aera.
<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Change-Starting-Position-and-Goal/PreScan_To_Add_a_Car.png" width="500">
</p>



### To add a new path:

Select Inherited Path Definition.

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Change-Starting-Position-and-Goal/PreScan_Select_Inherited_Path_Definition.png" width="500">
</p>

Draw the path manually on road.


Drag the car on the leftmost side of the path. 
<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Change-Starting-Position-and-Goal/PreScan_Draw_the_path_manually_on_road.png" width="500">
</p>



### Now trajecory will be assigned to the car and the path.

Right click on the car and select object configuration. The trajectory and speed profile are shown in the following figure.

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Change-Starting-Position-and-Goal/PreScan_Now_trajecory_will_be_assigned_to_the_car_and_the_path.png" width="500">
</p>

Run a simulation