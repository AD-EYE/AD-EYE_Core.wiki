### Repositories

autoware is split into multiple repositories:
- common
- core_planning
- core_perception
- ...

Most of those repositories should have a `dev` branch which was made for AD-EYE. If there is no `dev` branch yet, please create it.

To work on one or several of these, branch out from dev and commit to the created branch.
Once the task is done create a pull request to dev.

### Compiling autoware

while working on autoware you will need to recompile to see the result of your modifications.
To do so use the following commands:
```
cd
cd AD-EYE_Core/autoware.ai
AUTOWARE_COMPILE_WITH_CUDA=1 colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release
```