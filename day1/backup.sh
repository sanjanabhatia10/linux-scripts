#!/bin/bash

src="/home/$USER/devops-practice"
dest="/home/$USER/backup-$(date +%F)"
mkdir -p "$dest"
cp -r "$src" "$dest"
echo "Backup completed at $dest"
