sudo ufw status
sudo vi /etc/ssh/sshd_config
sudo service ssh restart
sudo sshd -T | grep permitrootlogin
sudo sshd -T | head -n 10
sudo sshd -T | grep -i permitrootlogin
ip -br a
sudo apt update
getent group sudo
groups GM
sudo adduser Kon
getent group sudo
sudo apt upgrade -y
sudo systemctl status unattended-upgrades
sudo unattended-upgrades --dry-run --debug
systemctl list-units --type-service --state-running
systemctl list-units --type=service --state-running
systemctl list-units --type=service --state=running
sudo ufw status
sudo apt update
apt list --upgradable
systemctl --failed
systemctl status systemd-networkd-wait-online.service 
systemctl  status upki-fetch.service
exit
sudo apt update
exit
