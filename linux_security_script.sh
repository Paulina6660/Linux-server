#!/bin/bash

PASS=0
FAIL=0

# checks if ssh is active
echo "Checking SSH status..."
if systemctl is-active --quiet ssh || systemctl is-active --quiet sshd; then
	echo "SSH is running"
	((PASS++))
else
	echo "SSH is not running"
	((FAIL++))
fi
# checks if root login is set to no
echo "Checking Root login status..."
Root_logon=$(sshd -T 2>/dev/null | awk 'tolower($1)=="permitrootlogin" {print tolower($2); exit}')

if [ "$Root_logon" = "no" ]; then
	echo "Root login is off"
	((PASS++))
else
	echo "Check root login config. (got ${Root_logon:-empty})"
	((FAIL++))
fi
# checks if firewall is active
echo "Checking UFW status..."
if ufw status | grep -q "Status: active"; then
	echo "UFW is active"
	((PASS++))
else
	echo "UFW is disabled"
	((FAIL++))
fi
# checks active and failed services 
echo "Failed services"
FAILED=$(systemctl --failed --no-legend --plain |
	awk 'NF {count++} END {print count +0}')
# checks & writes failed services in terminal
if [ "$FAILED" -eq 0 ]; then
	echo "PASS: All services are active"
	((PASS++))
else
	echo "FAIL: $FAILED service failed"
	((FAIL++))
	systemctl --failed --no-legend
fi
# shows results of the checks
echo "RESULTS"
echo "PASSED CHECKS: $PASS"
echo "FAILed CHECKS: $FAIL"
