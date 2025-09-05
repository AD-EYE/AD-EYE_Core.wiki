# AD-EYE

Welcome to the [AD-EYE](https://www.adeye.se/) project documentation repository. [One page wiki](https://github.com/AD-EYE/AD-EYE_Core/wiki/One-Page-Wiki)

AD-EYE is a platform for Automated Driving that started in the Mechatronics Unit at KTH, primarily for the purposes of functional safety. 

The main building blocks behind the software are: 

1. ROS (middleware)
2. Prescan (car simulator)
3. Autoware (nominal channel of the autonomous driving stack)

This repository is a collaborative effort from multiple people who worked in the project at KTH.

NOTE: Pay attention that not all information in this wiki is up to date. If you find any mispelling, broken links or new ways/methods to solve a problem, please raise an issue or pull request for further discussion &/or analysis. Make sure to follow the provided guidelines [ADD WIKI GUIDELINES HERE]. 

## Useful Links


- One drive: [One Drive Link](https://kth-my.sharepoint.com/:f:/r/personal/naveenm_ug_kth_se/Documents/[ADEYE_OD](https://kth-my.sharepoint.com/:f:/r/personal/naveenm_ug_kth_se/Documents/ADEYE_OD?csf=1&web=1&e=b2f6lm)?csf=1&web=1&e=b2f6lm)
- Trello: [https://trello.com/b/kBRz7fwb/ad-eye](https://trello.com/b/kBRz7fwb/ad-eye)
- Helping sheet : [AD‐EYE Commands cheat sheet](AD‐EYE-Commands-cheat-sheet)

## (Main) Contacts

- Naveen Mohan: naveenm@kth.se

---

## Platform Capabilities

- [Test automation](https://github.com/AD-EYE/AD-EYE_Core/wiki/Run-a-test-automation-experiment) 
- [OpenSCENARIO support](https://github.com/AD-EYE/AD-EYE_Core/wiki/OpenSCENARIO) 
- Reusable scenario database
- Code re-usability
- Safety checks
- Easy configuration
- [Fault Injection](https://github.com/AD-EYE/AD-EYE_Core/wiki/Fault-Injection)
- [Doxygen code documentation](https://github.com/AD-EYE/AD-EYE_Core/wiki/Code-Documentation) 

---


## Directory

### Information

- [Information about AD-EYE](Autonomous-Driving-Intelligence-(ADI))
- [Information about autoware.ai](Working-on-autoware)

### Getting Started
 
- [Run single simulation](Run-a-simulation): Try out AD-EYE by running a simple simulation. 

### One-computer Set-up Guides

- [Set-up one computer w/ Ubuntu + Windows VM](One-Computer-Setup)
- [Cloning the VM](Cloning-the-VM)
- [Instructions for Applying the ACS Patch](Instructions-for-applying-the-acs-patch)
- [Remote Desktop on the VM](Remote-Desktop-on-the-VM)

### AD-EYE Instalation Set-up Guides

#### Windows: 
- [Install Prescan](Install-PreScan)
- [Install MATLAB](Install-Matlab)

#### Ubuntu: 
- [Configure PC name and user](Configure-PC-name-and-user-account)
- [Install ROS Kinetic](Install-ROS-Kinetic)
- [Install NVIDIA drivers + CUDA](Install-CUDA-and-graphics-drivers): This guides shows how to install NVIDIA drivers on Ubuntu and CUDA.
- [Install SSDCaffe](Install-Caffe): This guides shows how to configure SSDCaffe (a library for training and inference of Deep Neural Networks).
- [Install Autoware & AD-EYE](Install-Autoware-and-AD-EYE): Download & set-up AD-EYE in your local computer. 
- [Install VectorMapper](Install-VectorMapper)

### AD-EYE Software

- [Custom ROS messages in Matlab](Custom-ROS-messages-in-Matlab)
- [Detection](Detection)
- [Fault Injection](Fault-Injection)
- [Fault Monitors](Fault-Monitors)
- [Frame Description](Frame-Description)
- [Software](Software)

### Software Engineering Guides 

- [Code Documentation](Code-Documentation)
- [Convention](Conventions)
- [Tools Setup](Tools-Setup)
- [Version Control Process](Version-Control-Process)
- [Version Control](Version-Control)
- [C++ Node Architecture](nodeArchitectureCPP)

#### Git
- [How to use Git on Windows](How-to-use-Git-on-Windows)
- [Git Commands](Git-Commands)
- [Git LFS](Git-LFS)
- [Git Statistics](Git-statistics)
- [Redoing Git History](Redoing-Git-History)

 
### Vector Mapping

- [Create a vector map](Create-a-vector-map)
- [Files Walkthrough](Files-Walkthrough)
- [General Description VectorMapper](General-Description-VectorMapper)
- [Raw Documents](Raw-documents)
- [Vector Mapper](Vector-Mapper)
- [Vector Mapper Rules](VectorMapper-Rules)

### OpenSCENARIO

- [Function Walkthrough](Function-Walkthrough)
- [OpenSCENARIO](OpenSCENARIO)
- [Run a test automation experiment](Run-a-test-automation-experiment)
- [Running an OpenScenario](Running-an-OpenScenario)

### NVIDIA Drive PX2 Guides

- [NVIDIA Drive PX2 (DPX2)](NVIDIA-Drive-PX2-Hardware): This guide contains specifications of the NVIDIA Drive PX2 HW.  
- [Reset DPX2 to factory settings](Reset-Nvidia-Drive-PX2---DPX2): List of steps to reset DPX2 to factory settings.    
- [Install AD-EYE on DPX2](Install-AD-EYE-on-DPX2): List of steps to install and set up AD-EYE (w/ Autoware) on the drive PX2. It also contains encountered bugs and possible workarounds. 
- [How to use PX2](How-to-use-PX2): Run a first simulation on the PX2 beginner guide, How to configure your computer to connect to it, how to solve SSH issues
- [OUTDATED - Install Autoware DPX2](Install-Autoware-PX2): List of steps to install and set up Autoware.ai on the drive PX2. **NOTE: According to the guide, this has been outdated since 2019.**

### FAQ

- [Bug Autoware](BugAutoware)
- [Known Issues and possible workarounds](Known-issues-and-possible-workarounds)
- [ROS message sizes in Simulink](ROS-message-sizes-in-Simulink)
- [Setup the DNS on a setup](Setup-the-DNS-on-a-setup)

### Other Pages

#### Creating from real world data

- [Create a point cloud map from a rosbag](pointcloud_map_from_rosbag)  
- [Create map from OpenStreetMap](Create-map-from-OpenStreetMap)  
- [Add roads and actors to Pex file](Add-road-and-actors-to-Pex-file)  
- [How to align Cloud_Map and Vector_Map](How-to-align-Cloud_Map-and-Vector_Map)
- [Research Proposal GPS position and Maps alignement](Research-Proposal--:-Enhancing-Vehicle-Localization-through-Multi‐Sensor-Fusion-and-Dynamic-Map-and-GPS-Alignment)

#### Working with City skylines

- [Extraction of 3d models from Cities Skylines](Extraction-of-3d-models-from-Cities-Skylines-game-and-incorporation-in-PreScan)  
- [Modding Cities Skylines game](Modding-Cities-Skylines-game)  

#### Other

- [ROS message sizes in Simulink](ROS-message-sizes-in-Simulink)
- [Disabling ROS logging](LOG-Generation-and-how-to-deactivate-it) 
- [Video creation](Video-creation)
- [Retrain a CNN on a custom dataset with ssdCaffe](Retrain-a-CNN-with-ssdCaffe) 
- [Store static objects layer in a file](Store-static-grid-map-layer-in-file)
- [Profile a ROS node with Callgrind](Profile-ROS-node-using-Callgrind)

- [One Page Wiki](One-Page-Wiki)
