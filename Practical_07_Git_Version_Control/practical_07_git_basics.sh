#!/bin/bash
# Practical 7: Fundamental Git Operations

# 1. Verify Git and Configure Identity
git --version
# git config --global user.name "Bhavika"
# git config --global user.email "bhavikasingla783@gmail.com"
# git config --global init.defaultBranch main
git config --list

# 2. Repository Initialization
mkdir -p ~/git_demo
cd ~/git_demo || exit
git init

# 3. Creating and Inspecting Untracked Files
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status

# 4. Staging and Committing Changes
git add README.md
git add .
git status
git commit -m "Initial commit: Add README.md and app.js"
git status

# 5. Modifying Files and Reviewing Differences
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"

# 6. Viewing Commit History
git log
git log --oneline
git log --stat
git log --oneline --graph
