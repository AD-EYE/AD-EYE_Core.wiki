


# How to use the VectorMapper

The VectorMapper is coded in a way that brings flexibility to the maximum possible during the creation of the world/ road network. But there are some rules that need to be applied in order to have a decent representation of your simulated world under the Vector Map format. You'll find all of those rules right here.
 
## Rules relating to Road Network

### Available RoadType

Every Road Type you can find on Prescan is supported by the VectorMapper, with only one expectation: The Flexible Road, which is for now not usable, and if used will leave a hole in your road network (two Curved roads can be used instead).

### Lane Adapter Road

You can use the Lane Adapter Road, but three rules should be kept in mind:

1. You can only add/remove **one** lane at a time.

2. You can only add/remove lanes going in the **x-direction**.

3. Lanes must be added or removed from the right side when going in the x-direction.

If those two rules are not respected, wrong results are to be expected.

### Roundabout

Just like the Lane Adapter Road, two rules are to be taken into account in order to have roundabout in your Road Network: 

1. **Every** crosssection **must** be connected to another road **(any road type expect X crossing, Y crossing, and Roundabout)**

2. The connection between a crosssection and another road must be done so that the origin point of the connecting road is **"shared"** by the crosssection and the connecting road (see below for a visual) 

[[Images/ExempleRoundabout.PNG]]

### X and Y Crossing

* X Crossing

Crosssections that in front of each other **must have the same number of lanes going each way**


* Y Crossing

Each crosssection must have **as much or more** lanes going each way then the sum of the two other crosssections

## Rules relating to Stop Lines and Traffic Lights

### Stop Line

In order to add a Stop line in your world, **use the Road marking called "BitmapRoadMarker"** which is a white STOP road marking. 

<p>
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/vector_map_stop_line_bitmap.png" width="650">
</p>

Place that road marking where you want your stop line to be. If you want to put a stop line on a multi-lane road, **you'll have to manually put each road marking for each lane concerned by the stop line**.

You **don't have/need to put the road marking for the X and Y crossing**, because stop lines are created when the road type is created. 

Try to put your road marking **as close as** possible from the middle of your lane.  

### Traffic Lights 

When placing a Traffic Light in your world, you have to **always make sure there is a corresponding stop line** near it.

For now, Traffic Light support for multiple lanes is not fully coded (see trello for more information)

