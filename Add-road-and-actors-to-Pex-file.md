# process to add road or actor on the Pex file

create a new experiment with Prescan or use existing one.

Copy Matlab files `add_nametoadd` and `writenametoaddToPexFile` where nametoadd is the name of the road or actor you would like to add, like BezierRoad. Paste in on the same folder than your experiment. 
You also need to have Matlab files `xml2struct` and `strcut2xml` on this folder. 

You need to have a template experiment. The variable `pathToTemplatePex = ['C:\Users\adeye\Desktop\real_world_data\TemplatePexFile\TemplatePexFile.pex'];` at the end of the Matlab file `add_nameoftheroad`need to have the good path to the template experiment. The template pex file must contain the road or the actor, you would like to add on your experiment.

On the Matlab file `add_nameoftheroad` change information of the road like you would. For example, you can change orientation and position of the road.
# Information neceessary to put correctly
## Bezier road


