#!/bin/bash

# ==========================================
# Project: Automating Daily Security Tasks
# Type: Bash Script (Linux)
# Author: [Your Name]
# ==========================================

echo "Starting Linux Security Check..."

# 1. Retrieve Last 5 Login Attempts
echo "Checking last 5 login attempts..."
last -n 5 > login_attempts.log
echo "Login attempts saved to login_attempts.log."

# 2. Check SSH Process Status
# We search for sshd. If your system doesn't run SSH, you can swap 'sshd' for 'bash' or 'systemd' to test.
echo "Checking SSH Daemon status..."
ps aux | grep sshd > ssh_process_check.log
echo "SSH process status saved to ssh_process_check.log."

echo "Linux Check Complete."