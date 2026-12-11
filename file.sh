#!/bin/bash

echo "===== FILE ENCRYPTOR ====="

echo "1. Encrypt File"
echo "2. Decrypt File"

read -p "Enter your choice: " choice

if [ "$choice" -eq 1 ]; then

    read -p "Enter file name: " file

    if [ ! -f "$file" ]; then
        echo "File not found!"
        exit 1
    fi

    openssl enc -aes-256-cbc -salt -pbkdf2 \
    -in "$file" -out "$file.enc"

    echo "File encrypted successfully!"

elif [ "$choice" -eq 2 ]; then

    read -p "Enter encrypted file name: " file

    openssl enc -d -aes-256-cbc -pbkdf2 \
    -in "$file" -out "${file%.enc}.dec"

    echo "File decrypted successfully!"

else
    echo "Invalid choice!"
fi
