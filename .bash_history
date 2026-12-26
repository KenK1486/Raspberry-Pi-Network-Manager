sudo apt update
apt install squeekboard
sudo apt install squeekboard
squeekboard
sudo apt instal squeekboard wfplug-squeek
sudo apt install squeekboard wfplug-squeek
squeekboard -version
squeekboard --version
sudo apt update
sudo raspi-config
sudo reoot
sudo reboot
sudo shutdown -h now
ip -br addr
ip route
sudo nmcli connection add type ethernet ifname eth0 con-name router-lan ipv4.method manual ipv4.address 10.0.0.100/24 ipv6.method disabled
sudo nmcli connection add type ethernet ifname eth1 con-name router-wan ipv4.method manual ipv4.address 20.0.0.100/24 ipv6.method disabled
ip -br addr
nmcli connection up router-lan 
ip -br addr
nmcli connection up router-wan
nmcli connection down router-lan 
nmcli connection down router-wan
ip -br addr
ls /etc/sysctl.d/90-router.conf
sudo vi /etc/sysctl.d/90-router.conf
cat /etc/sysctl.d/90-router.conf
sudo sysctl --system
nftables --version
cat /etc/nftables.conf 
sudo vi /etc/nftables.conf 
sudo nft -c -f /etc/nftables.conf
sudo systemctl enable nftables
sudo nft -f /etc/nftables.conf
ip route
cat /etc/sysctl.d/90-router.conf 
sysctl net.ipv4.ip_forward
cat /etc/nftables.conf 
nmcli connection show router-lan 
nmcli connection show router-wan
cat /etc/network/interface
cat /etc/network/interfaces
ls /etc/network/
sudo nmcli connection modify router-lan ipv4.gateway 10.0.0.1
ip -br route
ip route show default
sudo nmcli connection modify eth0 ipv4.gateway 10.0.0.1
cat /etc/os-release 
ip -br addr
git --version
ls /etc/passwd
ls /etc/passwd- 
more /etc/passwd- 
more /etc/passwd
search passwd
find passwd
find password
find pass
find --help
find -H pass
find -L pass
find -P pass
ls /dev
ls /home/
ls /proc/
ls /sys/
ls /var/
ls /usr/
ls 
ls /
ls /etc
ls /etc/security/
find passwdpolicy
find passwdpolicies
find passpolicies
find pwpolicy
find pwpolicies
more /etc/security/pwhistory.conf 
more /etc/security/opasswd 
more /etc/login.defs 
more /etc/security/namespace.conf 
more /etc/security/opasswd 
sudo more /etc/security/opasswd 
ls /etc/security/namespace.d/
ls
python -v
sudo nmcli connection up t-
sudo nmcli connection up router-lan
sudo nmcli connection up router-wan
sudo shutdown -h now
