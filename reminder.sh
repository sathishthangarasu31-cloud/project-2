#!/bin/bash

echo "===== SIMPLE REMINDER ====="

read -p "What should I remind you? " message

read -p "After how many seconds? " seconds

if ! [[ "$seconds" =~ ^[0-9]+$ ]]; then
    echo "Enter a valid number!"
    exit 1
fi

echo "Reminder set successfully!"

sleep "$seconds"

echo ""
echo "===== REMINDER ====="
echo "$message"
echo "===================="
