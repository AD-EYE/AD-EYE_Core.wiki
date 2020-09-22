## Copying the VM

To restore a virtual machine the content of the hard drive usually named `w10.qcow2` must be copied to `/var/lib/libvirt/images`.

`virtio-win-0.1.141.iso` needs to be placed in `/home/adeye/Downloads`.

The xml definition of the machine can then be imported using `virsh`.
Once virsh started use `define VM.xml` which will create a new VM as sefined in `VM.xml`.


Make sure that the CPU configuration is good and that the connection with the host and with the internet is working properly.


## Connection issues

Cleaning the iptables rules of the host that can cause issue for communicating between host and guest:
```
sudo iptables -P INPUT ACCEPT
sudo iptables -P FORWARD ACCEPT
sudo iptables -P OUTPUT ACCEPT
sudo iptables -t nat -F
sudo iptables -t mangle -F
sudo iptables -F
sudo iptables -X
```


To restore iptables:
```
sudo iptables-restore < save_iptables
```

To save iptables:
```
iptables-save > save_iptables
```

source: https://www.thomas-krenn.com/en/wiki/Saving_Iptables_Firewall_Rules_Permanently