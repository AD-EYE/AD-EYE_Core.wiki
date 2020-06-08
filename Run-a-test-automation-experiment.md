The test automation related files are contained `AD-EYE_Core/AD-EYE/TA/`.

# General process overview

### Windows side

The concept of the test automation is to run multiple simulations in a automated way. Prescan allows test automation with or without rebuilding the Prescan experiment.

The test automation with rebuild offer more maneuverability in the parameters to tune. Therefore, it is the one used. This allows to modify the parameters related to Prescan (such as sensors parameters for examples). Through Matlab code the Prescan experiment is then rebuild and the compilation sheet of the corresponding Simulink model  is regenerated.

Simulink constants can be modified using Matlab code before running the Simulink experiment.


### Linux side

To modify the parameters on the ROS side a set of launch files templates is used. In thoss templates each parameter points to a path on the ROS parameter server. From the Matlab side the wanted values are loaded on the ROS parameter server on the corresponding paths and then, the template files are modified to replace the path by the value pointed by that path.


### Test automation parameters values

The values used for the test automation are defined in csv files or Excel sheets. Those files are all located in the `AD-EYE_Core/AD-EYE/TA/` folder.




# Editing a test automation scenario

# Running a test automation scenario
