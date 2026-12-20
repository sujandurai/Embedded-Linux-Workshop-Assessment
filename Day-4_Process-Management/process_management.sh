#!/usr/bin/env bash
# Read-only Linux process and kernel thread diagnostic report.

set -euo pipefail

echo "=========================================="
echo "Process Snapshot Report"
echo "Host: $(hostname)"
echo "User: $(whoami)"
echo "Date: $(date -Is)"
echo "Kernel: $(uname -r)"
echo "=========================================="
echo

echo "--- Memory Summary (free -h) ---"
free -h
echo

echo "--- Top 10 Processes by CPU Usage ---"
ps -eo pid,ppid,user,ni,%cpu,%mem,stat,comm --sort=-%cpu | head -n 11
echo

echo "--- Top 10 Processes by Memory Usage ---"
ps -eo pid,ppid,user,ni,%cpu,%mem,stat,comm --sort=-%mem | head -n 11
echo

echo "--- Sample Kernel Threads (children of PID 2 / kthreadd) ---"
ps --ppid 2 -o pid,ppid,user,%cpu,%mem,stat,comm --sort=-%cpu | head -n 16
echo

echo "--- Total Counts ---"
echo "Total processes: $(ps -e --no-headers | wc -l)"
echo "Kernel threads (ppid=2): $(ps --ppid 2 --no-headers | wc -l)"
echo "Current user ($USER) processes: $(ps -u "$USER" --no-headers | wc -l)"
