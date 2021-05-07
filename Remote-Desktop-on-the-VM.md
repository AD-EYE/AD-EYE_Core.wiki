### Enabling remote desktop by port forwarding

To enable remote desktop access to the windows virtual machine the Ubuntu host needs to forward all incoming connections on the Remote Desktop port (3389).

Typing the following commands with the proper IP adresses (130.237.59.134 is in this example the public IP while 192.168.122.125 is the address of the VM on the NAT and 192.168.122.1 the address of Ubuntu on the NAT) will enable the port forwarding.

```
sudo iptables -t nat -A PREROUTING -p tcp -d 130.237.59.134 --dport 3389 -j DNAT --to-destination 192.168.122.125:3389
sudo iptables -I FORWARD -m state -d 192.168.122.1/24 --state NEW,RELATED,ESTABLISHED -j ACCEPT
```

### Saving the firewall rules

The previous commands set up the port forwarding but do not make it persistant. To do so run `sudo apt-get install iptables-persistent`. During the installation the user will be prompted to save the rules. Choose yes for both IP v4 and v6.

The following commands allow to manually save the iptable rules:

```
iptables-save > /etc/iptables/rules.v4
ip6tables-save > /etc/iptables/rules.v6
```

### Restoring Iptables rules
If at some point the remote connection is not working anymore, the rules might have been lost (it seems to happen on startup). In that case the problem is solved by restoring them using the following commands:
```
sudo su
iptables-restore < /etc/iptables/rules.v4
exit
```