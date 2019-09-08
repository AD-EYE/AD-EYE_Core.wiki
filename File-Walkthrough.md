


## File by File Walkthrough of the Vector Mapper


 
## Utils.py

Utils.py
•	Circle_from_p1p2r(p1,p2,r)
Give the position of the center of the cercle going throught P1 qnd P2 with a radius equal to r
•	Radius_of_circle(p1,p2,angle)
Give the radius of a circle that goes thought P1and P2 with the angle between P1Center and P2Center being equal to angle
•	Dist(p1,p2)
Return the distance between P1 and P2

 
## Path.py

Define the useful geometry in order to build the different available roadtypes
	Define the building block (Bend,Curve and Straight) that will be use to define every RT (Roundabout, Straight Road and so on)
In order to do that, the first class define is an iterable class which will define the actual path (with points!) of the object that will be define later
	Path 
Define the actual path object which is iterable 
o	Init 
o	Next 
Those two define the iterable class
o	Getstart/Getend 
Provide the start/end point of the path (the eval function use in those functions are define for each path type cf 3 next classes)
	Bend(Path)
Define a path which is a part of a circle 
o	Init 
X0, y0 : Starting Coordinate of the Bend Path
A0 : Global heading of the ST point 
da : Heading at the end point relative to the curve heading
r : distance of the curve from the center of the circle used to rep the curve
Path.init(self, 1/r, np.ad(da)) =>  init the path with the right values 
o	Eval(t) 
Return the coordinate of the point at t 

	Curve(Path)
Define a path which is represented by a Bezier Curve
o	Init 
Xs, ys : Tab of 4 points that define the Bezier curve
Offset : The offset allow to offset the curve according to your liking (similar to the b in ax+b) 
c : Points defining the curve itself
Path.init(self, 1/len( c ), 1) =>  init the path with the right values 

o	Dpdt(t) 
Calculate the next iteration ???

o	eval(t) 
Return the coord of the point at t

	Straight(Path)
Define a path which is represented by a Straight line
o	Init 
X0, y0 : Starting Coordinate of the Bend Path
h : Global Heading of the road
Path.init(self, 1, 0),l =>  init the path with the right values 

o	eval(t) 
Return the coord of the point at t

