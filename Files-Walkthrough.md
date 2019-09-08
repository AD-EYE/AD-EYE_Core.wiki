# File by File Walkthrough of the VectorMapper

## Utils.py

•	**Circle_from_p1p2r(p1,p2,r)**

Give the position of the center of the circle going through P1 and P2 with a radius equal to r


•	**Radius_of_circle(p1,p2,angle)**

Give the radius of a circle that goes thought P1and P2 with the angle between P1Center and P2Center being equal to the angle


•	**Dist(p1,p2)**

Return the distance between P1 and P2



## Path.py

Define useful geometry in order to build different available road types. So basically,
define the building block (Bend, Curve, and Straight) that will be used to define every RT (Roundabout, Straight Road and so on)
In order to do that, the first class define is an iterable class which will define the actual path (with points!) of the object that will be defined later

* Path 

>Define the actual path object which is iterable
 
-_Init_

-_Next_

>Those two define the iterable class

-_Getstart/Getend_

>Provide the start/end point of the path (the eval function used in those functions are defined for each path type cf 3 next classes)

* Bend(Path)

Define a path which is a part of a circle 

-_Init_

>x0, y0: Starting Coordinate of the Bend Path

>A0: Global heading of the ST point 

>da: Heading at the endpoint relative to the curve heading

>r: distance of the curve from the center of the circle used to rep the curve

>Path.init(self, 1/r, np.ad(da)) =>  init the path with the right values 

-_Eval(t)_

>Return the coordinate of the point at t 

* Curve(Path)

Define a path which is represented by a Bezier Curve

-_Init_

>xs, ys: Tab of 4 points that define the Bezier curve

>Offset: The offset allow to offset the curve according to your liking (similar to the b in ax+b) 

>c: Points defining the curve itself

>Path.init(self, 1/len( c ), 1) =>  init the path with the right values 

-_Dpdt(t)_

>Calculate the next iteration

-_eval(t)_

>Return the coord of the point at t

* Straight(Path)

Define a path which is represented by a Straight line

-_Init_

>x0, y0: Starting Coordinate of the Bend Path

>h: Global Heading of the road

>Path.init(self, 1, 0),l =>  init the path with the right values 

-_eval(t)_

>Return the coord of the point at t


## Road.py

Define all the road type (RT) that made the simulation (Straight Road, Bend road, X crossing and so on) using the geometry define in path.py
Here how this module shapes up: First we define a class name Road. We do this because every RT has some things in common (such as a centerline, lanes, speed limits, edges and so on)
Then using this class, we build each RT as a class that uses the Road class as an object and define the rest of things that are unique to the specific RT (For instance, for Roundabout, you’ll see the mention of exit lanes)

* Road

So just like class Path, this class define an object road that will be used by each RT class

-Init 

>ID: String that ref the RT (those ID are defined by prescan, cf List of ID)

>c: Tab of point OR Path Object that defines the centerline of the Road

>e1/e2: Tab of point OR Path Object that defines the edges of the Road

>l: Tab of lanes (so it’s basically a tab of tab of points representing the lanes of the roads)

>SpeedLimit/RefSpeed: Define the speed limit of the road and the speed at which you should go (ref speed)

-Getstart/getend  

>Give the centers point of the beginning /ending of the road

* BendRoad(Road)

This class define the RT bend road which is a turn that can be represented by a part of a circle

-_Init_ 

>ID: Give the ID of BendRoad to feed it to the init method of Road Class

>x0, y0: Starting point (STP) of the road (center of the road)

>l: Tab of lanes (so it’s basically a tab of tab of points representing the lanes of the roads)

>h: global heading of the road at the STP

>rh: Heading relative of the end of the road

>lw: lane width

>nb_of_lanes: nb of lanes in total

>nb_of_lanes_in_x_dir : nb of lanes going in the x-direction

>Init fill up e1/e2 / c / l of the Road object with the Bend class define in path.py

* CurvedRoad(Road)

This class define the RT curve road with is a road define by a Bezier curve

-_Init_ 

>ID: Give the ID of BendRoad to feed it to the init method of Road Class

>x0, y0: Starting point (STP) of the road (center of the road)

>l: Tab of lanes (so it’s basically a tab of tab of points representing the lanes of the roads)

>h: global heading of the road at the STP

>rh: Heading relative of the end of the road

>lw: lane width

> nb_of_lanes: nb of lanes in total

>nb_of_lanes_in_x_dir : nb of lanes going in the x-direction

>cp1: Represent the distance between the first control point (P1) to the STP w/ an angle between those two points of h 

>cp2: Represent the distance between the snd control point (P2) to the STP w/ an angle between those two points of rh 

>dx/dy : offset endpoint / STP

* StraightRoad(Road)

This class defines the RT StraightRoad which is a ... Straight road!

-_Init_ 

>ID: Give the ID of StraightRoad to feed it to the init method of Road Class

>x0,y0: Starting point (STP) of the road (center of the road)

>l: Tab of lanes (so it’s basically a tab of tab of points representing the lanes of the roads)

>h: global heading of the road at the STP

>lw: lane width

>nb_of_lanes: nb of lanes in total

>nb_of_lanes_in_x_dir : nb of lanes going in the x-direction

>Init fill up e1/e2 / c / l of the Road object with the Bend class define in path.py

* AdapterRoad(Road)

This class define the RT AdapterRoad which is a road use to add/remove a lane

-_Init_ 

>ID: Give the ID of StraightRoad to feed it to the init method of Road Class

>x0,y0: Starting point (STP) of the road (center of the road)

>l: Tab of lanes (so it’s basically a tab of tab of points representing the lanes of the roads)

>h: global heading of the road at the STP

>lw: lane width

>nb_of_lanes: nb of lanes in total

>nb_of_lanes_in_x_dir: nb of lanes going in the x-direction

>Init fill up e1/e2 / c / l of the Road object with the Bend class define in path.py
