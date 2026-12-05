#!/bin/bash
# Practical 3: Directory-oriented commands (cd, pwd, mkdir, rmdir)

# 1. Create nested directory structure
mkdir -pv ~/PracticalFolder/dir_lab
cd ~/PracticalFolder/dir_lab || exit

# 2. Print Working Directory (Logical and Physical)
pwd -L
pwd -P

# 3. Create deep subfolder structure with permissions 755
mkdir -pm 755 app/build/logs/2026

# 4. Safely remove empty nested directories
rmdir -pv app/build/logs/2026
