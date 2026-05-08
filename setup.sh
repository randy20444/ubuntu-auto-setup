#!/bin/bash

echo "=================================="
echo " Ubuntu Auto Setup Started "
echo "=================================="

sudo apt update && sudo apt upgrade -y

echo "Installing packages..."

while read package; do
    sudo apt install -y $package
done < packages.txt

echo "=================================="
echo " Setup Completed Successfully "
echo "=================================="