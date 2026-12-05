#!/bin/bash
# Practical 13: System Performance Monitoring in Linux

echo "=== 1. Memory & Swap Usage (free -h) ==="
free -h

echo "=== 2. Virtual Memory & CPU Activity (vmstat 1 3) ==="
vmstat 1 3

echo "=== 3. CPU & Disk I/O Statistics (iostat) ==="
if command -v iostat >/dev/null 2>&1; then
    iostat
else
    echo "iostat not installed. Install via: sudo apt install sysstat"
fi

echo "=== 4. Top Processes Snapshot (top -b -n 1) ==="
top -b -n 1 | head -n 20

echo "=== 5. Interactive Monitoring (Run manually) ==="
echo "Run 'top' (press 'q' to exit) or 'htop' (press 'F10' to exit)"
