##  Goal
The purpose of this page is to describe how to add in Capella the viewpoints that you want. 

##  Software
Two softwares will be used : Capella and Capella Studio.

Capella : https://www.eclipse.org/capella/download.html

Capella Studio : https://www.eclipse.org/capella/download.html (same link, but at the bottom of the page)

This wiki page has been written using Capella version 1.4.0 and Capella Studio version 1.4.0. You can always migrate your Capella project if you are not using the right version as shown below :

[[Images/migration_capella.png]]

## Creating a new viewpoint
In Capella studio, create a new DSL viewpoint project, targeting the Capella platform :

[[Images/new_DSL_project.PNG]]

 3 writable files should have been created :
   - **_myViewpoint_.spec.vtext** : which is your main file that will include the other files
   - **_myViewpoint_.conf.vtext** : (which should be generated entirely)
   - **_myViewpoint_.data.vtext** : which describes the global architecture of your viewpoint

With the help of [this video](https://youtu.be/lhNvmjHRa0o) or [this one](https://youtu.be/NWCyKsPfc2Y), along with what you could find on this small [Kitalpha Wiki](https://wiki.eclipse.org/Kitalpha/viewpoint), you should be able to describe the architecture that you want for your viewpoint in the data.vtext file. (the shortcut for the content assist is CTRL+Space).

Regarding the syntax, you have to learn what you can from both videos and the Wiki, but you can also install all the Capella add-ons from the [official page](https://www.eclipse.org/capella/addons.html) and look at the source code. To do that, extract the files from _CapellaInstallationFolder_/capella/eclipse/dropins/_addonname_/eclipse/plugins/org.polarsys.capella.vp._name_.vpdsl\__version_ and go into the "model" folder.

Following the videos, you then have to generate automatically the **_myViewpoint_.ui.vtext** file that summarize what should be displayed on the User Interface of the viewpoint (what should appear when you double-click on your viewpoint in a Capella diagram). You probably won't have to change much things on this file.

Next, you have to generate automatically the **_myViewpoint_.diagram.vtext** file that describe how you want the viewpoint to appear in a Capella diagram. Most importantly, you have to specify which diagram you wish to extend (extended-diagram: PhysicalArchitectureBlank, for instance). Then each node of your viewpoint is described. You should import the container PAB_PC which **I think** gives you all the basis of the representation tools of Capella. This is also here that you could add some visual feedback with methods (see [this moment](https://youtu.be/lhNvmjHRa0o?t=1022) of the video) .Finally, the basic actions of the Capella palette (create a node, drop it, delete it), are automatically generated at the bottom of this file for each nodes. 

I know that you can also add a **_myViewpoint_.services.vtext** to declare rules and services but for now I do not know how to use those. My viewpoints work well without.

## Generating, testing, packaging
 1) While on **_myViewpoint_.spec.vtext**, right click on the code and select "generate viewpoint". It will allow you to test your viewpoint before packaging it.

 2) Select run configurations..., right click on eclipse>New configuration, and select the following settings to simulate the Capella environment.

[[Images/run_configuration.PNG]]

 3) Run some tests, continue editing the package as long as you are not happy with it.

 4) Once you are done, right click on **_myViewpoint_.spec.vtext** and select "generate and package viewpoint". Copy and paste the generated folder in your Capella dropins folder.

 5) Launch Capella, make sure the viewpoint manager is open with Window>Show View>Others...>Kitalpha>Viewpoints Manager. Then double click on the wanted diagram to select it. Reference your viewpoint by right-clicking on it and selecting "Reference" in the viewpoint manager, then enable the view of your viewpoint with the following icon as shown below. The tools you created should now appear in the palette, and you can place your nodes in the diagram the way you implemented it.

[[Images/viewpoint_layer_button.PNG]]