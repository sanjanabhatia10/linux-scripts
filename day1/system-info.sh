#!/bin/bash
echo "Hostname: $(hostname)"
echo "Current user: $(whoami)"
echo "Uptime:"
uptime
echo "Disk usage:"
df -h /
