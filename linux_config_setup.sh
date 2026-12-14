#!/bin/bash

# controll script is run w sudo
if [ "$EUID" -ne 0 ]; then
	echo "Run script with sudo"
	exit 1
fi

echo "Starting configuration..."

echo "Updating system..."
apt update
apt upgrade -y

echo "Installing ssh..."
apt install openssh-server -y

# Activates ssh on start
systemctl enable ssh
systemctl start ssh

# turn off ssh root login
echo "Configuring SSH..."
sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config

# controll config
sshd -t || exit 1
systemctl reload ssh


echo "Installing firewall..."
apt install ufw -y

echo "Configuring firewall..."

ufw default deny incoming
ufw default allow outgoing

# allow specific traffic. change IP
ufw allow from 10.6.667.0/24 to any port 22 porto tcp

ufw --force enable

echo "Installing automatic security updates..."

apt install unattended-upgrades -y
dpkg-reconfigure -f noninteractive unattended-upgrades

systemctl enable unattended-upgrades
systemctl start unattended-upgrades

echo "Configuration complete!"
