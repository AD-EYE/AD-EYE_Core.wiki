## On Ubuntu:
Edit, with administrative rights, the file `/etc/hosts`.
Write the IP address and the name of the Windows computer.

![](https://gits-15.sys.kth.se/melissac/Picture/blob/master/hosts_file_%20Ubuntu.png)

To find the IP address, run `ipconfig` in a Windows command promd (cmd). The correct address is the __IPv4 Address__.

![](https://gits-15.sys.kth.se/melissac/Picture/blob/master/IP_address_Windows.PNG)

## On Windows:
Open the file `C:\Windows\System32\drivers\etc\hosts`, write the IP address and the name of the Ubuntu computer.

![](https://gits-15.sys.kth.se/melissac/Picture/blob/master/hosts_file_Windows.PNG)

To find the IP address, run `ifconfig` in an Ubuntu terminal. The correct one is the __virbr0__.

![](https://gits-15.sys.kth.se/melissac/Picture/blob/master/IP_address_Ubuntu.png)