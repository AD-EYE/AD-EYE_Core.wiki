## On Ubuntu:
Edit, with administrative rights, the file `/etc/hosts`.
Write the IP address and the name of the Windows computer.

![](https://gits-15.sys.kth.se/melissac/Picture/blob/master/hosts_file_%20Ubuntu.png) [PICTURE IS MISSING HERE]

To find the IP address, go to the Windows computer, run `ipconfig` in the Windows command prompt (search for **cmd**). The correct address is the __IPv4 Address__.

![](https://gits-15.sys.kth.se/melissac/Picture/blob/master/IP_address_Windows.PNG) [PICTURE IS MISSING HERE]

## On Windows:
Open the file `C:\Windows\System32\drivers\etc\hosts`, write the IP address and the name of the Ubuntu computer.

![](https://gits-15.sys.kth.se/melissac/Picture/blob/master/hosts_file_Windows.PNG) [PICTURE IS MISSING HERE]

To find the IP address, run `ifconfig` in an Ubuntu terminal. The correct one is the __virbr0__.

Note that __virbr0__ is for PCs with virtual machines, which happens when you link the Ubuntu host with a virtual machine through a virtual network and not with a physical internet connection.  

![](https://gits-15.sys.kth.se/melissac/Picture/blob/master/IP_address_Ubuntu.png) [PICTURE IS MISSING HERE]