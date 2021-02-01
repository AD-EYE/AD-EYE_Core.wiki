
- **Setting the rosmaster IP adress**
`export ROS_MASTER_URI=http://ROS_MASTER_IP:11311/`
It is reasier to add that line to the `.bashrc` file if the usage as a slave will be recurrent.

- **Couldn't find an AF_INET address for [adeyeXX]**
The adress of **all** Ubuntu computers in the ROS network must be entered in `/etc/hosts` with the associated hostname