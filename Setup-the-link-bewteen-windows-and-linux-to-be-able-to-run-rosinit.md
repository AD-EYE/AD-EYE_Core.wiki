# Error that can show up if the computers aren't linked
- In matlab, when you run `rosinit('name_of_the_linux_computer')`, this error can show up: 
`Cannot connect to ROS master at http://lenovo-laptop:11311. Check the specified address or hostname.`

- In linux termial, after connecting matlab, this type of message is prompt: `Couldn't find an AF_INET address for [DESKTOP-GN0SSH]`

# Step to follow to resolve the issue
### On linux
- In the file /etc/hosts, make sure linux computer name is link with the ip adresse 127.0.1.1. You can edit the file with the command `sudo gedit /etc/hosts`
- Search for the IPv4 address of the computer. You can run `ifconfig` in a terminal
- Reboot the computer
### On windows
- In the file `C:\Windows\System32\drivers\etc\hosts`, in a new line write the IPv4 adress and the name of linux cumputer. For example: `130.237.57.244 linux-computer`. You need the administrator's rights to edit the file.
- Reboot the computer