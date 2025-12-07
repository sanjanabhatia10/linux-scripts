# Day 1 --- Linux Essentials, Permissions, Scripting & Git Setup

## 1. Basic Linux Commands

### 🔹 Navigation

    ls        # list files
    ll        # long listing
    cd        # change directory
    pwd       # print current directory

### 🔹 File Viewing

    cat file
    less file
    head file
    tail file

### 🔹 File Operations

    touch file.txt
    mkdir folder
    mv source target
    cp source target
    rm -rf folder

## 2. File Ownership & Permissions

Every file has:

-   Owner\
-   Group\
-   Others

### Permission Values

  Permission   Meaning   Value
  ------------ --------- -------
  r            read      4
  w            write     2
  x            execute   1

### Hands-on Commands

    chmod 755 file
    chmod 644 file
    chown sbhatia file
    chgrp devopsgrp file

## 3. Hard Links & Soft Links

### 🔹 Hard Link

-   Shares same inode\
-   Survives even if original file is deleted\
-   Acts like a duplicate name

```{=html}
<!-- -->
```
    ln original.txt hardlink.txt

### 🔹 Soft Link (Symbolic Link)

-   Shortcut to another file\
-   Breaks if original file is deleted

```{=html}
<!-- -->
```
    ln -s /path/to/file symlink.txt

### Key Difference

  Hard Link                       Soft Link
  ------------------------------- --------------------------------
  Same inode                      Different inode
  Works after original deletion   Breaks after original deletion
  Cannot link directories         Can link directories

## 4. Inodes

An inode stores:

-   Permissions\
-   Ownership\
-   Timestamps\
-   File size\
-   Data block locations

Used by Linux internally to track files.

## 5. Special Linux Permissions

### 1) Sticky Bit --- `1xxx`

    chmod 1777 folder

-   Everyone can write\
-   Only owner can delete\
-   Used in `/tmp`

### 2) SetGID --- `2xxx`

    chmod 2777 folder

-   Files inside inherit group of the folder

### 3) SetUID --- `4xxx`

    chmod 4755 binaryfile

-   Program runs with the file owner's permissions\
-   Only works on binary executables

## 6. Shell Scripting Basics

### Concepts Covered

-   Shebang → `#!/bin/bash`\
-   Environment variables → `$USER`, `$HOME`\
-   Command substitution → `$(command)`

### Example Script

    #!/bin/bash

    echo "Hostname: $(hostname)"
    echo "Date: $(date +%F)"
    echo "Logged in as: $USER"
    echo "Uptime: $(uptime -p)"

## 7. Git & GitHub Setup

### Git Initialization

    git init

### Set Remote Repo

    git remote add origin git@github.com:sanjanabhatia10/linux-scripts.git
    git remote -v

### Git Identity

    git config --global user.name "Sanjana"
    git config --global user.email "your-email@example.com"

## SSH Key Setup

### Generate Key

    ssh-keygen -t ed25519 -C "your_email@example.com"

### Start SSH Agent

    eval "$(ssh-agent -s)"

### Add Private Key

    ssh-add ~/.ssh/id_ed25519

### Copy Public Key

    cat ~/.ssh/id_ed25519.pub

Add it to GitHub → Settings → SSH & GPG Keys.

## Git Workflow Used Today

    git add .
    git commit -m "Day 1 tasks"
    git push -u origin main

# ✅ Day 1 Summary

You completed:

-   Linux basic commands\
-   Permissions & ownership\
-   Hard & soft links\
-   Inodes\
-   Special permissions (Sticky Bit, SetGID, SetUID)\
-   Shell scripting fundamentals\
-   Git setup\
-   SSH authentication\
-   Pushed Day 1 folder to GitHub
