# Summary
* [Get Started](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#get-started)
  * [Useful Links](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#useful-links)
  * [Visual Studio Setup](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#visual-studio-setup)
  * [Write a simple Mod](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#write-a-simple-mod)
* [Using ModTools for reverse engineering](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Modding-Cities-Skylines-game#using-modtools-for-reverse-engineering)

# Get started
## Useful links
* [CSL Modding page ](https://cslmodding.info/)
* [Modding API - Cities: Skylines](https://skylines.paradoxwikis.com/Modding_API#Official_Modding_API)
* [For Mod Setup](https://skylines.paradoxwikis.com/Advanced_Mod_Setup)
* [Modding Basic](https://skylines.paradoxwikis.com/Modding_Basics)
* [ILSpy C# Decompiler](https://github.com/icsharpcode/ILSpy)
* [Boformer's tutorials](https://community.simtropolis.com/forums/topic/73404-modding-tutorial-0-your-first-mod/) Very useful
## Visual Studio setup

* Download Visual Studio 2019, choosing "Community". 
* You will have to open the "Visual Studio Installer" then. Select **.NET desktop development** and then select the **.NET Framework** of your choice.

[[Images/CSLmod1.png]]

* Open Visual Studio 2019 and create a new project, find and select **Class Library (.NET Framework)**

[[Images/CSLmod2.png]]

* Give the project a name, the location should be here →`C:\Users\adeye\AppData\Local\Colossal Order\Cities_Skylines\Addons\Mods`. There should be a way to use the location of your choice but so far this method works. Do not forget to tick "**Place solution and project in the same directory**"

[[Images/CSLmod3.png]]

## Write a simple mod
* First, you will a have to add reference to the project. Go to **References → Add Reference → Browse**

[[Images/CSLmod4.png]]

`C:\Program Files (x86)\Steam\steamapps\workshop\content\255710\530771650` (for PrefabHook - it is a game mod that you have to subscribe for if you want to use it for your mods)

[[Images/CSLmod5.png]]

`C:\Program Files (x86)\Steam\steamapps\common\Cities_Skylines\Cities_Data\Managed` (for all the important assemblies)

[[Images/CSLmod6.png]]

* After selecting the assemblies you want (in the picture above I have highlighted the most important ones) you can add them and tick them.

[[Images/CSLmod7.png]]

* We can now write a litte first mod: now you have a class called class1.cs, you can delete it. **Right click on the .csproj → Add → New Item → Class → Give your class a name (I have chosen MyFirstMod) → Click on Add**. 

* Replace all you code with: 

***
`using System;                                                                                                                                      
using ICities;
namespace Wiki
{
	public class MyFirstMod : IUserMod
	{
		public string Name => "First Mod";
		public string Description => "My First Mod";
	}
}`

[[Images/CSLmod11.png]]
***


* Right click on the .csproj (here it is called Wiki) go to properties then Build Events copy and paste the following for the post build event: 

    `_mkdir "%25LOCALAPPDATA%25\Colossal Order\Cities_Skylines\Addons\Mods\$(SolutionName)"
     del "%25LOCALAPPDATA%25\Colossal Order\Cities_Skylines\Addons\Mods\$(SolutionName)\$(TargetFileName)"
     xcopy /y "$(TargetPath)" "%25LOCALAPPDATA%25\Colossal Order\Cities_Skylines\Addons\Mods\$(SolutionName)"_`

* **IMPORTANT NOTE**: Unfortunatly, the post build event sometimes won't work. In that case, **copy** 
(From →`C:\Users\adeye\AppData\Local\Colossal Order\Cities_Skylines\Addons\Mods\Wiki\bin\Debug`)  
and **paste** 
(here →`C:\Users\adeye\AppData\Local\Colossal Order\Cities_Skylines\Addons\Mods\Wiki\`) the .dll (with the name of the project, here it is Wiki.dll)

[[Images/CSLmod9.png]]

* **Open the game → Content manager → Mod (or Camera Script)**. If your mod does not appear, make sure you have copied the .dll to the good place, and restart the game. Your mod is likely to appear in "Camera Script" but when you will improve your mod it might change its location to "Mod".

[[Images/CSLmod10.png]]



* You can toggle the button On/Off to activate or desactivate the mod (our little mod does nothing yet).

# Using ModTools for reverse engineering 
* ModTools is a Mod for Cities: Skylines [Steam ModTools: For more info](https://steamcommunity.com/sharedfiles/filedetails/?id=450877484)

* By clicking the arrow on top right corner, the objects explorer will be enabled. By hoovering with your mouse on an object you can see its ID and the asset name. It can be for cars, buildings, roads, pedestrians...

[[Images/CSLmodtool1.png]]

[[Images/CSLmodtool2.png]]

* When hoovering on a car, you can open the scene explorer by clicking on the left mouse button. It will open you all information related to the selected car for instance: his ID, his location, his velocity, the current path ID and many more.You can also see the "path" of the selected vehicle at the top of the window, it is important when coding because it shows you from where you can access to selected objects. 

[[Images/CSLmodtool3.png]]

* Clicking on the road will also open the scene explorer. From there you can have access to the "path",  you can see that it is the class "NetManager" that deals with the roads. This road is surrounded by nodes, you can then have access to the IDs of those nodes. In addition, you will also have access to the left and right roads (if its exists).

[[Images/CSLmodtool4.png]]

[[Images/CSLmodtool5.png]]

* By clicking on the nodes, you will also have access to the node's information:

[[Images/CSLmodtool6.png]]

* If we go back to the vehicles scene explorer, you can find something called Path. At the right there is a button called "Show path unit" and if you click on it this will appear (see below). A path is composed of 12 positions (road segments). When we are at the end of the path, an other path is attributed to the vehicle.

[[Images/CSLmodtool7.png]]


