# Run a Simulation

[[Images/PreScan_Build.png]]
[[Images/PreScan_Simulink.png]]
[[Images/Simulink_Folder.png]]
[[Images/Simulink_Experiment.png]]
[[Images/Simulink_Compilation.png]]

# Message length in Simulink
Some of the messages sent in Simulink exceed the maximum array size and have to be manually modified the first time that the simulation is going to be executed in a computer or when the length of the message changes (for example, by changing the resolution of the lidar).

The easiest way to find the messages that have to be modified is to execute the simulation and look at the error messages. In the following image, it is possible to see that the "Data"  variable inside the "sensor_msgs/Image" message has a wrong length.

[[Images/Message_length_1.png]]

The message length can be modified in _tools > Robotic Operating Sistem > Manage array sizes_.

[[Images/Message_length_2.png]]

The result should be as follows:

[[Images/Message_length_3.png]]
