#!/bin/bash

# checks if script is executed with sudo
if [ "$EUID" -ne 0 ]; then
	echo "Run script with sudo"
	exit 1
fi

echo "Starting configuration..."

# updates packages
echo "Updating system..."
apt update
apt upgrade -y

# installs openSSH service
echo "Installing ssh..."
apt install openssh-server -y

# Starts and enables ssh on startup
systemctl enable ssh
systemctl start ssh

# turns off ssh root login
echo "Configuring SSH..."
sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config

# checks ssh config for syntax error
sshd -t || exit 1
systemctl reload ssh

# installs uncomplicated firewall
echo "Installing firewall..."
apt install ufw -y

echo "Configuring firewall..."

# sets default firewall rules
ufw default deny incoming
ufw default allow outgoing

# allow specific traffic. change IP
ufw allow from 10.6.667.0/24 to any port 22 porto tcp

# turns on firewall immediately and configures it to start on boot without asking for confirmation
ufw --force enable

echo "Installing automatic security updates..."

# installs automatic security update tool
apt install unattended-upgrades -y
# configures the package and creates config files
dpkg-reconfigure -f noninteractive unattended-upgrades

# Starts and enables security updates on startup
systemctl enable unattended-upgrades
systemctl start unattended-upgrades

echo "Configuration complete!"
