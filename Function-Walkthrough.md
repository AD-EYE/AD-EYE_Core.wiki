<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Function-Walkthrough/OpenScenario_Diagram.png" width="500">
</p>

* **OpenScenarioMod.m:** Creates multiple .xosc files when a [x,y,z] (x is the first value of the array, z the end, y the step value.) object is detected. Then creates multiple .xosc files based on this array. _Inputs:_ name_experiment (name of the original .xosc file).  _Outputs:_ listOfNames (array with the names of the created .xosc files).

* **API_main.m:** Main function which calls the other function to create the OpenSCENARIO dynamics. _Inputs:_ name_ego (the name of the ego vehicle in Prescan), name_experiment (name of the Prescan experiment) and name_experiment_template (name .xosc file).  _Outputs:_ -.

* **xml2struct.m:** Function which creates a structure from a XML type file. _Inputs:_ XML file. _Outputs:_ structure array.

* **struct2xml.m:** Function which creates a XML type file from a structure array. _Inputs:_ structure array. _Outputs:_ XML file.

* **slblocks.m:** Function to make a library visible in the Simulink Library Browser. _Inputs:_ -. _Outputs:_ -.

* **delete_files.m:** Function which deletes old files which do not have the OpenSCENARIO changes in them. _Inputs:_ folder_name (the name of newly created folder), name_experiment (name of the Prescan experiment).  _Outputs:_ -.

* **initialize_actors.m:** Function which calls parameter_sweep_initalPositions.m based on the object type. _Inputs:_ models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file), Struct_pex (structure made from .pex file of the Prescan experiment). _Outputs:_ Struct_OpenSCENARIO, Struct_pex , models.

* **parameter_sweep_initalPositions.m:** Function which changed the initial positions of the actors in the .pex file. _Inputs:_ Struct_OpenSCENARIO (structure made from .xosc file), Struct_pex (structure made from .pex file of the Prescan experiment), k (value dependent on the object type in Prescan), i (for loop index) . _Outputs:_ Struct_pex (structure made from .pex file of the Prescan experiment). 

* **parameter_sweep_vehicle.m:** Function which changes vehicle parameters **(not used).** 

* **parameter_sweep_pedestrian.m:** Function which changes pedestrian parameters **(not used).**

* **parameter_sweep_bicycle.m:** Function which changes bicycle parameters **(not used).** 

* **weather_conditions.m:** Function which changes the the weather conditions of the Prescan experiment. _Inputs:_ models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file), Struct_pex (structure made from .pex file of the Prescan experiment). _Outputs:_ Struct_pex , models.

* **trajectory_declaring.m:** Function which creates a variable which contains all the trajectory information. _Inputs:_ models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file).  _Outputs:_ trajectory_variable (variable containing trajectory information).

* **initial_velocity_declaring.m:** Function which creates a variable which contains all the initial velocity information. _Inputs:_ models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file).  _Outputs:_ Velocity_variable (variable containing initial velocity information).

* **trajectory_counter.m:** Function which creates two variable which contain the number of lateral and longitudinal trajectories. _Inputs:_ models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file), trajectory_variable (variable containing trajectory information).  _Outputs:_ Lateral_events (number of lateral trajectories), Longitudinal_event (number of longitudinal trajectories). 

* **simulink_ego.m:** Function which adds the main ROS blocks to the ego vehicle in Simulink from the ROS_lib library, it also adjusts the constant R (rainfall rate, see Prescan manual p. 497). _Inputs:_ name_simulink (the name of the Simulink file in of the Prescan experiment), models (structure made from .pb file of the Prescan experiment), name_ego (the name of the ego vehicle in Prescan), Struct_pex (structure made from .pex file of the Prescan experiment).  _Outputs:_ -. 

* **trajectory_labels.m:** Function which adds labels to SELF_Demux in Simulink per declared actor in the .xosc file. _Inputs:_ Velocity_variable (variable containing initial velocity information), models (structure made from .pb file of the Prescan experiment), name_simulink (the name of the Simulink file in of the Prescan experiment). _Outputs:_ -. 

* **initial_velocity_dynamics.m:** Function which adds a constant velocity block in Dynamics_Empty in Simulink per declared actor in the .xosc file. _Inputs:_ name_simulink (the name of the Simulink file in of the Prescan experiment), models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file), Velocity_variable (variable containing initial velocity information). _Outputs:_ -. 

* **trajectory_dynamics.m:** Function which adds trajectories in Dynamics_Empty in Simulink per declared actor in the .xosc file. _Inputs:_ name_simulink (the name of the Simulink file in of the Prescan experiment), models (structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (structure made from .xosc file), trajectory_variable (variable containing trajectory information), Lateral_events (number of lateral trajectories), Longitudinal_event (number of longitudinal trajectories),name_ego (the name of the ego vehicle in Prescan). _Outputs:_ -. 
