


## VectorMapper


Welcome to the VectorMapper wiki ! You'll find here plenty of usefull (hopefully) informations about the 
vector mapping code as well as the Vector Map format itself
Note : At the time of writing, there is not a lot of public documentation available on the vector map format
You'll have access here to every bit of knowledges the AD-Eye team discover on its own (in a grueling process,
most of the time). But there still are some parts of the Vector Map format that's unknown. If you happen to have
knowledge about the VM format that's not in this wiki, feel free to complete it !
 
## The Format

[[Images/VMFormat.png]]

The VectorMap format define the road network by breaking down lanes and roadedges with Points, which are basically x,y,z coordinate.
In our case those point are never more than 1 meter apart. The VectorMap format link a Node to each Points. Those Nodes are then use 
to define what a Lane is : A Lane in the VectorMap format, is mainly define by two Nodes, the starting Node of the Lane and the ending Node of
the Lane. You'll also find the ID of the Lane located before and after the Lane being defined, as well as the a Junction variable, an integer 
give you information on the Junction (Normal = 0, Left Branching = 1, Right Branching = 2, Left Merging = 3, Right Merging = 4, Composition = 5)
and a Span variable, which tells you the lenght of the Lane. Every Lanes in the Vmap fomart is also linked to a DTLane, 
that gives out even more informations on the Lane : The Direction, and total distance travel by the car up until this Lane.

But you can define much more than Lanes using the VMap format: Roadedges for instances, are define using Lines. Lines are basically two points,
 the starting point of the Line and the ending point of the Lines, and just like Lanes, you'll also find out more informations in its definition 
such as the lines before and after the Line of study.

Lines are also use to define Stoplines, which are linked to a Lane (via a variable called LinkID, which is the ID of the Lane that is link to the Stopline,
and an be linked to a Traffic Light with the variable called TLID. If linked to a Traffic Light, TLID will be equal to one of the three ID representing a 
traffic light (cf below), and in the case of a standalone stopline, TLID would be equal to 0.

Finally , the Traffic Light is describe using something called a Vector : 3 points defining the 3 lights (red, orange and green) coordinates. And just like
the stopline, a Traffic light need to be linked to a lane (which will always be the same as its own stopline)

To better understand the VectorMap format, you'll find here an example showcassing our previous explaination in a more visual way. 
[[Images/ExampleVMFormat.png]]

## The Code

[[Images/VMapperGeneralView.png]]

The VectorMapper was origanally coded by a group of students from ESKH using Python. Since then two members of the Ad-Eye team
work with the code to expand its functionallity : Jose MGS and Nicolas H. 

In order to generate the CSV file that define your simulated roadnetwork, the first thing you need to do is to give the right path to the VectorMapper so that
it can localize the Pex file describing the simulated world created in Prescan. Then, you just need to use the main.py file in Pex Extraction Data folder.

When you do that, the first module which dives into action is the Parse module. The Parse module's job is to go and get the relevant
informations in the PEX File that define the Road Network (and the entire Simulated World) created in Prescan. Using the Road and 
the Statical Object Modules, that define each roadtypes/statical objects that you can find in Prescan using the geometry and some mathematical functions
deifned in the Path and the Utils Modules, the Parse module will output a Road list containing every Roads defined with the relevant 
geometrical parameters that make the Road Network of our simulated world.

That List is then given to the PreProc Module, which will basically break the roads into lanes, edges and so on. Then those are fed to the last module,
the Vmap Module, that actually "translate" those lanes and edges and center lines in the VectorMap format and export all of those informations in the CSV files.

So to sum up, you give the localization of the Pex File containing the RoadNetwork you want to put under the VectorMap format, launch the Main.py and you'll get the
CSV files that define your RN in the Vector Map format, alongside a previsualization of the RN using the matplot library of Python.

[[Images/ExempleOutputVMapper.png]]
