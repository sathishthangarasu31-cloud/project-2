#!/bin/bash

echo "===== FILE DOWNLOADER ====="

read -p "Enter file URL: " url

read -p "Enter file name: " filename

if command -v wget >/dev/null 2>&1; then

    wget -O "$filename" "$url"

elif command -v curl >/dev/null 2>&1; then

    curl -L -o "$filename" "$url"

else
    echo "wget or curl not installed!"
    exit 1
fi

echo "Download completed!"
