#!/bin/bash
# Practical 9: GitHub Repository Management & Remote Synchronization

# Replace YOUR_USERNAME with your GitHub username (e.g., bhavikasingla81)
REPO_URL="https://github.com/bhavikasingla81/github-sync-demo.git"

# 1. Create and Link Local Repository
mkdir -p ~/github-sync-demo
cd ~/github-sync-demo || exit
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main
git remote add origin "$REPO_URL"
git remote -v

# 2. Push Local Commits to GitHub
# git push -u origin main

# 3. Clone Remote Repository (Simulate Second Workspace)
# cd ~
# git clone "$REPO_URL" cloned_project
# cd ~/cloned_project
# git log --oneline

# 4. Make Changes in Cloned Copy and Push
# echo "New line added from secondary environment." >> README.md
# git add README.md
# git commit -m "docs: Update README from secondary workspace"
# git push

# 5. Pull Remote Updates to Primary Workspace
# cd ~/github-sync-demo
# git pull origin main
# cat README.md
# git log --oneline
