#!/bin/bash
#
# Last update: 28/11/2026
#
# Added Python3 in AppImage to qbittorrent configuration folder
#
#set -x

## Added Python3 in AppImage to qbittorrent configuration folder

#set -x
cd ~/.config/qBittorrent/

link_AppImage="https://github.com/ryuuzaki42/Python_to_make_AppImage/releases/download/06/python3.13.3-cp313-cp313-manylinux2014_x86_64.AppImage"
wget -c "$link_AppImage"

file_AppImage=$(ls python3.*.AppImage)
chmod +x "$file_AppImage"

# Backup configuration
cp qBittorrent.conf qBittorrent.conf.back

# Update qBittorrent configuration
sed -i 's|pythonExecutablePath=.*|pythonExecutablePath='$PWD/$file_AppImage'|' qBittorrent.conf

# Check
#grep "pythonExecutablePath" qBittorrent.conf
