#!/bin/bash

PASS=0
FAIL=0

echo "SSH"
if systemctl is-active --quiet ssh || systemctl is-active --quiet sshd; then
	echo "SSH is running"
	((PASS++))
else
	echo "SSH is not running"
	((FAIL++))
fi

echo "Root login"
Root_logon=$(sshd -T 2>/dev/null | awk 'tolower($1)=="permitrootlogin" {print tolower($2); exit}')

if [ "$Root_logon" = "no" ]; then
	echo "Root login is off"
	((PASS++))
else
	echo "Check root login config. (got ${Root_logon:-empty})"
	((FAIL++))
fi

echo "UFW"
if ufw status | grep -q "Status: active"; then
	echo "UFW is active"
	((PASS++))
else
	echo "UFW is disabled"
	((FAIL++))
fi

echo "Failed services"
FAILED=$(systemctl --failed --no-legend --plain |
	awk 'NF {count++} END {print count +0}')

if [ "$FAILED" -eq 0 ]; then
	echo "PASS: All services are active"
	((PASS++))
else
	echo "FAIL: $FAILED service failed"
	((FAIL++))
	systemctl --failed --no-legend
fi

echo "RESULTS"
echo "PASSED CHECKS: $PASS"
echo "FAILed CHECKS: $FAIL"
