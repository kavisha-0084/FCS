#!/bin/bash
# Practical 4: Basic and User Status Commands

echo "=== User Identity & Session Management ==="
whoami
id
who -H
tty

echo "=== System Telemetry & Environment ==="
uname -a
uptime
free -h
hostname
date
cal

echo "=== Help & Navigation Aids ==="
whatis ls
# man man
# help cd
# history 10

echo "=== Privilege Escalation & Power Management (Reference) ==="
echo "su - <user> | sudo -l | clear | sudo reboot"
