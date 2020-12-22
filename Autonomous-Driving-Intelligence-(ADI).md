## Architecture

In the current state the Autonomous Driving Intelligence (ADI) is composed of two separate control channels:
- The nominal channel
- The safety channel

The ADI is entirely running using ROS as a middleware. The channels define different frames that are described [here](Frames-Description).

[[Images/AD-EYE_Overview.jpg]]


### The nominal channel

The nominal channel is the channel in control during nominal conditions. It is base o the open source project Autoware.

### The safety channel

The safety channel was entirely developed at KTH. Its role is to monitor the nominal channel and to make sure it stays within its operational envelope.


## ROS structure and features

To start the different components several launch files