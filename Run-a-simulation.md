--

# Message length in Simulink
Some of the messages sent in Simulink exceed the maximum array size and have to be manually modified the first time that the simulation is going to be executed in a computer or when the length of the message changes (for example, by changing the resolution of the lidar).

The easiest way to find the messages that have to be modified is to execute the simulation and look at the error messages. In the following image, it is possible to see that the "Data"  variable inside the "sensor_msgs/Image" message has a wrong length.

![image](https://gits-15.sys.kth.se/storage/user/8436/files/eb584600-35be-11e9-8a46-c9173802529e)

The message length can be modified in _tools > Robotic Operating Sistem > Manage array sizes_. 

![image](https://gits-15.sys.kth.se/storage/user/8436/files/b1d30b00-35bd-11e9-906e-a460b4037adb)

The result should be as follows:

![image](https://gits-15.sys.kth.se/storage/user/8436/files/979a2c80-35bf-11e9-8388-903989969b81)

