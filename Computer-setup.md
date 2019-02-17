# Ubuntu update (needed to install Chrome)

`sudo apt-get update`

`sudo apt-get upgrade`

`sudo apt -f install`

# Nvidia drivers
`sudo add-apt-repository ppa:graphics-drivers/ppa`

`sudo apt update`

`sudo apt install nvidia-387`

Reboot

# Install netgear A6100 wifi adapter

`sudo apt update`

`sudo apt install git`

`git clone https://github.com/abperiasamy/rtl8812AU_8821AU_linux.git`

`cd rtl8812AU_8821AU_linux`

`make`

`sudo make install`


# Sources
Nvidia drivers: https://www.tecmint.com/install-nvidia-drivers-on-ubuntu/

Wifi adapter: https://askubuntu.com/questions/1027094/netgear-a6100-ac600-wifi-adapter-driver