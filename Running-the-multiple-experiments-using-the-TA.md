* Go to AD-EYE and open TA_OpenSCENARIO_interface. Rename name_ego accordingly to the name of the ego vehicle in Prescan, rename name_experiment to the name of the experiment of Prescan.

* In Matlab go AD-EYE/OpenSCENARIO/Code, Run only OpenScenarioMod.m and only API_main.m.

[[Images/Running_api.PNG]]

The number of experiments created is accordingly to the size of the array in the main .xosc file. 

* In Matlab go AD-EYE/TA, Run only TACombinations.m and only TA.m. The length of EgoNameArray, ExpNameArray and AutowareExpNameArray should be equal. TACombinations.m will create a TAOrder.csv with all the combinations of experiments given in the input. In the picture belong 16 combinations are created in TAOrder.csv for example.

[[Images/Running_multiple_experiments.PNG]]

TA.m will run all the experiments.