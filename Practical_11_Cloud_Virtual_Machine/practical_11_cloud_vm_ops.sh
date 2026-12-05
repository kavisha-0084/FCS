#!/bin/bash
# Practical 11: Basic Linux Operations on Cloud-Based Virtual Machine (cloud-lab-vm)

pwd
ls
mkdir -p cloudlab
cd cloudlab || exit
echo "Cloud Computing Lab" > test.txt
cat test.txt
whoami
free -h
df -h
uname -a
