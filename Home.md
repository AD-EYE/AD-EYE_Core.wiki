# AD-EYE

Welcome to the [AD-EYE](https://www.adeye.se/) project documentation repository. 

AD-EYE is a platform for Automated Driving that started in the Mechatronics Unit at KTH, primarily for the purposes of functional safety. 

The main building blocks behind the software are:  

1. ROS (middleware)
2. Prescan (car simulator)
3. Autoware (nominal channel of the autonomous driving stack)

This repository is a collaborative effort from multiple people who worked in the project at KTH.

NOTE: Pay attention that not all information in this wiki is up to date. If you find any mispelling, broken links or new ways/methods to solve a problem, please raise an issue or pull request for further discussion &/or analysis. Make sure to follow the provided guidelines [ADD WIKI GUIDELINES HERE]. 

## Useful Links


- Box folder: [https://kth.app.box.com/folder/53895848591](https://kth.app.box.com/folder/53895848591)
- Trello: [https://trello.com/b/kBRz7fwb/ad-eye](https://trello.com/b/kBRz7fwb/ad-eye)

## (Main) Contacts

Naveen Mohan: naveenm@kth.se
Konstatin Tyurin : konstaty@kth.se

---

## Platform Capabilities

- [Test automation](https://github.com/AD-EYE/WIKI/wiki/Run-a-test-automation-experiment) 
- [OpenSCENARIO support](https://github.com/AD-EYE/WIKI/wiki/OpenSCENARIO) 
- Reusable scenario database
- Code re-usability
- Safety checks
- Easy configuration
- [Fault Injection](https://github.com/AD-EYE/WIKI/wiki/Fault-Injection)
- [Doxygen code documentation](https://github.com/AD-EYE/WIKI/wiki/Code-Documentation) 

---


## Directory (Under Revision) - The guides below are under revision or will be revised

### Information

- [Information about AD-EYE](Autonomous-Driving-Intelligence-(ADI).md)
- [Information about autoware.ai](Working-on-autoware.md)

### Getting Started
 
- [Run single simulation](Run-a-simulation): Try out AD-EYE by running a simple simulation. 

### One-computer Set-up Guides

- [Set-up one computer w/ Ubuntu + Windows VM](One-Computer-Setup.md)
- [Cloning the VM](Cloning-the-VM.md)
- [Instructions for Applying the ACS Patch](Instructions-for-applying-the-acs-patch.md)
- [Remote Desktop on the VM](Remote-Desktop-on-the-VM.md)

### AD-EYE Instalation Set-up Guides

#### Windows: 
- [Install Prescan](Install-PreScan.md)
- [Install MATLAB](Install-Matlab.md)

#### Ubuntu: 
- [Configure PC name and user](Configure-PC-name-and-user-account.md)
- [Install ROS Kinetic](Install-ROS-Kinetic.md)
- [Install NVIDIA drivers + CUDA](Install-CUDA-and-graphics-drivers.md): This guides shows how to install NVIDIA drivers on Ubuntu and CUDA.
- [Install SSDCaffe](Install-Caffe.md): This guides shows how to configure SSDCaffe (a library for training and inference of Deep Neural Networks).
- [Install Autoware & AD-EYE](Install-Autoware-and-AD-EYE.md): Download & set-up AD-EYE in your local computer. 
- [Install VectorMapper](Install-VectorMapper.md)

### AD-EYE Software

- [Custom ROS messages in Matlab](Custom-ROS-messages-in-Matlab.md)
- [Detection](Detection.md)
- [Fault Injection](Fault-Injection.md)
- [Fault Monitors](Fault-Monitors.md)
- [Frame Description.md](Frame-Description.md)
- [Software](Software.md)

### Software Engineering Guides 

- [Code Documentation](Code-Documentation.md)
- [Convention](Conventions.md)
- [Tools Setup](Tools-Setup.md)
- [Version Control Process](Version-Control-Process.md)
- [Version Control](Version-Control.md)
- [C++ Node Architecture](nodeArchitectureCPP.md)

#### Git
- [How to use Git on Windows](How-to-use-Git-on-Windows.md)
- [Git Commands](Git-Commands.md)
- [Git LFS](Git-LFS.md)
- [Git Statistics](Git-statistics.md)
- [Redoing Git History](Redoing-Git-History.md)

 
### Vector Mapping

- [Create a vector map](Create-a-vector-map.md)
- [Files Walkthrough](Files-Walkthrough.md)
- [General Description VectorMapper](General-Description-VectorMapper.md)
- [Raw Documents](Raw-documents.md)
- [Vector Mapper](Vector-Mapper.md)
- [Vector Mapper Rules](VectorMapper-Rules.md)

### OpenSCENARIO

- [Function Walkthrough](Function-Walkthrough.md)
- [OpenSCENARIO](OpenSCENARIO.md)
- [Run a test automation experiment](Run-a-test-automation-experiment.md)
- [Running an OpenScenario](Running-an-OpenScenario.md)

### NVIDIA Drive PX2 Guides

- [NVIDIA Drive PX2 (DPX2)](NVIDIA-Drive-PX2-Hardware.md): This guide contains specifications of the NVIDIA Drive PX2 HW.  
- [Reset DPX2 to factory settings](Reset-DPX2.md): List of steps to reset DPX2 to factory settings.  
- [Install Autoware DPX2](Install-Autoware-PX2.md): List of steps to install and set up Autoware.ai on the drive PX2. **NOTE: Acording to the guide, this has not been tested since 2019.**  
- [Install AD-EYE on DPX2](Install-AD-EYE-on-DPX2.md): List of steps to install and set up AD-EYE (w/ Autoware) on the drive PX2. It also contains encountered bugs and possible workarounds. 

### FAQ

- [Bug Autoware](BugAutoware.md)
- [Known bugs and possible workarounds](Known-bugs-and-possible-workarounds.md)
- [ROS message sizes in Simulink](ROS-message-sizes-in-Simulink.md)
- [Setup the DNS on a setup](Setup-the-DNS-on-a-setup.md)

### Other Pages

#### Creating from real world data

- [Create a point cloud map from a rosbag](pointcloud_map_from_rosbag)  
- [Create map from OpenStreetMap](Create-map-from-OpenStreetMap)  
- [Add roads and actors to Pex file](Add-road-and-actors-to-Pex-file)  


#### Working with City skylines

- [Extraction of 3d models from Cities Skylines](Extraction-of-3d-models-from-Cities-Skylines-game-and-incorporation-in-PreScan)  
- [Modding Cities Skylines game](Modding-Cities-Skylines-game)  

#### Other

- [ROS message sizes in Simulink](ROS-message-sizes-in-Simulink)  
- [Video creation](Video-creation)
- [Retrain a CNN on a custom dataset with ssdCaffe](Retrain-a-CNN-with-ssdCaffe) 
- [Store static objects layer in a file](Store-static-grid-map-layer-in-file)

- [One Page Wiki](One-Page-Wiki.md)
