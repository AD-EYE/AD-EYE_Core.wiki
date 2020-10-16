Matlab version should be **2019a or lower** to be compatible with Prescan 2020.1.
Instructions to download Matlab can be found [here](https://intra.kth.se/it/programvara-o-system/programvara/installera/download/matlab-sso/mathworks-sign-in-and-activate-1.998290).

## List of Add-ons to be included during Matlab installation:
* Aerospace blockset
* Aerospace toolbox
* Computer vision toolbox
* DSP System Toolbox
* Image processing toolbox
* Matlab coder
* Navigation Toolbox (Only if you use Matlab 2019b or newer)
* Robotic systems toolbox
* ROS toolbox (Only if you use Matlab 2019b or newer)
* Signal processing toolbox
* Simulink coder

## List of Add-ons that can be installed from the Add-ons Explorer (after installation):
* MinGW-w64

## Create a symlink to the AD-EYE Simulnk library:
Run the Command Prompt as administrator and execute the following command
```
mklink C:\Users\adeye\Documents\MATLAB\adeye_lib.slx C:\Users\adeye\AD-EYE_Core\AD-EYE\lib\adeye_lib.slx
```

***
##### Next step: [Install PreScan](Install-PreScan)<br/>Back to the overview: [Installation](Installation)