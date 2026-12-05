#!/bin/bash
# Practical 12: Virtualization Lab - Basic Operations inside Virtual Machine (Kali-Lab)

pwd
ls
mkdir -p lab
cd lab || exit
echo "Virtualization Lab" > test.txt
cat test.txt
uname -a
free -h
