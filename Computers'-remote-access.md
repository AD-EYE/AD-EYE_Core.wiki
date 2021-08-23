## # 
## Booking rules

Prior to any usage please book the computer on: https://www.clustermarket.com/

When committing on the computer make sure to have updated the git config with your own name and email adress and use a generated token.


## Loging IDs:

|  Computer name | Operating system  | Remote ID  | TeamViewer Password | User Password | VNC Password|
|---|---|---|---|---|---|
| adeye02w  | Windows  | Teamviewer ID: 417498483 (check with Maxime to know which OS is booted)<br/> Windows remote desktop IP: 130.237.57.121 | adeyeTeam-lic | adeye-lic02 |  |
|   | Ubuntu  | Teamviewer ID: 783628171 (check with Maxime to know which OS is booted)| adeyeTeam-lic | adeye-lic02 | adeyeTeam-lic |
| adeye05  |  Ubuntu | Teamviewer ID: 1377374373| @dU05-eye | @deye_U05 | persona |
|   | Windows (virtual machine)  | Windows remote desktop IP: 130.237.59.134 | ad-W05_eye | @deye_W05 |
| adeye06  | Ubuntu  | Teamviewer ID: 1582648652 | adeyeU062021 | adcoreU06032021 | VaNdCeye06 |
|   | Windows (virtual machine)  | Teamviewer ID: 1798595751 <br/> Windows remote desktop IP: 130.237.59.165 | teamAdeye06 | adcoreW06 |
| adeye07  | Ubuntu  | Teamviewer ID: 656211214 | adeyeTeam-07| Uad07eye| VaNdCeye07 |
|   | Windows (virtual machine)  | Windows remote desktop IP: 130.237.59.222 |  | winadeye07 |
| adeye08  | Ubuntu  | Teamviewer ID: 658506035 | ad-eye08 | ad-eye@ad-core | ItRainsALot05 |
|   | Windows (virtual machine)  | Windows remote desktop IP: 130.237.59.235 | | ad-eye08 |
| 7440_laptop  | Ubuntu  | Teamviewer ID: 556996451 | adeye2030| adeye2021 |
| 7490_laptop  | Ubuntu/Windows dual boot  |  | | adeye7490 |
| HK5 | Ubuntu | Teamviewer ID: 812965669 | t5nm42 | adHK5eye |
| HK6 | Ubuntu | Teamviewer ID: 809346577 | adcoreHK6 | adcoreHK6 |
|     | Windows |                         |           | adcoreHK6 |
|lenovo_laptop| Ubuntu |                         |           | adeyeadeye |
| | Windows |                         |           | adlenovoeye|
| old-adeye01 |Ubuntu|  |   |Odeye_U01|
| old-adeye02 | Ubuntu |  |  | adcoreHK8 |

## Setup

#### Windows remote desktop
To connect to the computer using remote desktop protocol you must be on KTH network. If working remotely, you need to use KTH VPN (https://www.lan.kth.se/vpn/) to access KTH network and then use remote desktop (RDP connections from outside of the network are blocked).

##### Issue with the connection

When the computer has been rebooted the port forwarding might not work anymore for the RDP connection to the Windows VM. In that case use the following commands:
```
sudo su
iptables-restore < /etc/iptables/rules.v4
exit
```

## Known issues
Sometimes, the connection to the virtual machine is not possible. In that case, try to restart it using the Ubuntu host. If after reboot the connection is still impossible, contact Maxime.