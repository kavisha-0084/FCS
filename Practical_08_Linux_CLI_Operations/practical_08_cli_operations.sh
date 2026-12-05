#!/bin/bash
# Practical 8: Basic Linux Command-Line Operations

# 1. Environment Navigation & Inspection
pwd
ls
ls -l
ls -la
cd /tmp && pwd && cd ~ || exit

# 2. Directory & File Creation
mkdir -p ~/cli_lab/notes ~/cli_lab/data
cd ~/cli_lab || exit
touch notes/day1.txt notes/day2.txt data/dataset1.csv
ls -R

# 3. File Copying, Moving, and Renaming
echo "Linux CLI Fundamentals - Day 1 Notes" > notes/day1.txt
echo "Linux CLI Fundamentals - Day 2 Notes" > notes/day2.txt
cp notes/day1.txt notes/day1_backup.txt
mv notes/day1_backup.txt data/
mv notes/day2.txt notes/day2_archived.txt
ls -l notes data

# 4. Viewing File Contents
cat notes/day1.txt
cat -n notes/day1.txt notes/day2_archived.txt
head -n 5 /etc/passwd
tail -n 5 /etc/passwd

# 5. Obtaining Command Assistance & Documentation
whatis cp
whatis ls
# cp --help
# man mkdir
# man -k "directory"

# 6. Safe Cleanup (interactive)
cd ~ || exit
# rm -i ~/cli_lab/data/day1_backup.txt ~/cli_lab/data/dataset1.csv
# rmdir ~/cli_lab/data
# rm -r -i ~/cli_lab
