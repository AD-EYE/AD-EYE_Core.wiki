The RCV state machine is entirely in `manager.py`.

States numbers are defined to know which state the vehicle is in (since the features lists are not necessarily unique). 

Features lists in `manager.py` define which features are activated for each state as shown in the following code excerpt. Modifying these lists allows to change the features per state.

```
INITIALIZING_FEATURES = [
        # "Recording",
        "Map",
        # "Sensing",
        # "Localization",
        # "Fake_Localization",
        # "Detection",
        # "Mission_Planning",
        # "Motion_Planning",
        "Switch",
        # "SSMP",
        "Rviz",
        # "Experiment_specific_recording"
    ]
```



The change of state can be done by publishing a Boolean on a certain topic according to the following diagram. 

[[Images/rcv_state_machine.png]]

### Rosbags

Rosbags are saved in the path defined in the variable `ROSBAG_PATH` (not this path is from home as later ~ is added as a prefix)

Bash is used to start and stop rosbags recordings.