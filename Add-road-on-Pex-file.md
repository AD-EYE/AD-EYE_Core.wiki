create a new experiment with Prescan or use one.

Copy Matlab files `add_nameoftheroad` and `writenameoftheroadToPexFile` where nameoftheroad is the name of the road you would like to add, like BezierRoad. Paste in on the same folder than your experiment. 
You also need to have Matlab files `xml2struct` and `strcut2xml` on this folder. 

You need to have a template experiment. The variable `pathToTemplatePex = ['C:\Users\adeye\Desktop\real_world_data\TemplatePexFile\TemplatePexFile.pex'];` at the end of the Matlab file `add_nameoftheroad`need to have the good path to the template experiment.

On the Matlab file `add_nameoftheroad` change informations of the road like you would. For exemple you can change orientation and position of the road. 
