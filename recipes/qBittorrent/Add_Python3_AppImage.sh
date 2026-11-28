#!/bin/bash
#
# Last update: 28/11/2026
#
# Added Python3 in AppImage to qBittorrent configuration folder
#
#set -x

echo -en "\n Add Python3 in configuration or remove? 1 - Add, 2 Remove: "
read option_run

cd ~/.config/qBittorrent/

if [ "$option_run" == 1 ]; then
    echo -e "\n Adding python3 in AppImage to: $PWD\n"

    link_AppImage="https://github.com/ryuuzaki42/Python_to_make_AppImage/releases/download/06/python3.13.3-cp313-cp313-manylinux2014_x86_64.AppImage"
    wget -q -c "$link_AppImage"

    file_AppImage=$(ls python3.*.AppImage)
    chmod +x "$file_AppImage"

    # Backup configuration
    cp qBittorrent.conf qBittorrent.conf.back

    # Update qBittorrent configuration
    sed -i 's|pythonExecutablePath=.*|pythonExecutablePath='$PWD/$file_AppImage'|' qBittorrent.conf

    # Check
    #grep "pythonExecutablePath" qBittorrent.conf
elif [ "$option_run" == 2 ]; then
    echo -e "\n Removing python3 in AppImage to: $PWD\n"

    # Delete the Python3 in AppImage file
    rm python3.*.AppImage

    # Remove part of configuration with pythonExecutablePath
    sed -i 's|pythonExecutablePath=.*|pythonExecutablePath=|' qBittorrent.conf
else
    echo -e "\n Error: option \"$option_run\" not found\n"
    exit 1
fi
echo -e "Done\n"
