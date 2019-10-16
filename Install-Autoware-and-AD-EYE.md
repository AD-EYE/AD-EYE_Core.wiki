## Getting the repository

Clone the AD-EYE repository and check the dev branch

    git clone https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core.git
    cd AD-EYE_Core
    git checkout dev

Get all the Autoware repositories

    cd autoware.ai
    ./autoware.ai.repos.run

## Install Autoware

### System dependencies for Ubuntu 16.04 / Kinetic

    sudo apt-get update
    sudo apt-get install -y python-catkin-pkg python-rosdep ros-$ROS_DISTRO-catkin gksu
    sudo apt-get install -y python3-pip python3-colcon-common-extensions python3-setuptools python3-vcstool
    pip3 install -U setuptools

### Install dependencies using rosdep

    rosdep update
    rosdep install -y --from-paths src --ignore-src --rosdistro $ROS_DISTRO

### Compile the workspace

With CUDA support

    AUTOWARE_COMPILE_WITH_CUDA=1 colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release

Without CUDA Support

    colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release

### Update the bashrc

    echo "source $HOME/AD-EYE_Core/autoware.ai/install/setup.bash --extend" >> ~/.bashrc
    exec bash

## Install AD-EYE

