In order to have a coherent codebase despite a large number of people working on the project, the conventions presented on this page need to be followed.


## Coding conventions

| Language | link |
| -- | -- |
| C++ | http://wiki.ros.org/CppStyleGuide |
| Python | follow C++ conventions: http://wiki.ros.org/CppStyleGuide |
| Javascript | http://wiki.ros.org/JavaScriptStyleGuide |
| Matlab | https://www.ee.columbia.edu/~marios/matlab/MatlabStyle1p5.pdf (for functions use camelCase)|


Naming checklist:
* file names
* variable names
* class names
* function names

To generate documentation for the code the comments should follow the guidelines under the section **Documenting the code** [here](Code-Documentation).


## Folder conventions

### Experiments folders
For experiments everything should be in `AD-EYE_Core/AD-EYE/Experiments` as in the following example.
The two important points are the **folder naming and structure** and the **Prescan experiment names**.

```bash
W01_Base_Map
├── Mapping
│   ├── W01_Base_Map_cs_hws.mat
│   ├── W01_Base_Map_cs.slx
│   ├── W01_Base_Map_cs.slxc
│   └── W01_Base_Map.pex
├── Pointcloud_Files
│   ├── pcd10220632.pcd
│   ├── pcd10225742.pcd
├── Simulation
│   ├── W01_Base_Map_cs_hws.mat
│   ├── W01_Base_Map_cs.slx
│   ├── W01_Base_Map_cs.slxc
│   └── W01_Base_Map.pex
└── Vector_Map_Files
    ├── dtlane.csv
    ├── lane.csv
    ├── line.csv
    ├── node.csv
    ├── point.csv
    ├── roadedge.csv
    ├── signaldata.csv
    ├── stopline.csv
    ├── vector.csv
    └── whiteline.csv
```
