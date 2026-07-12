#!/bin/bash

clear

echo "================================="
echo "         Nc-i7 Codez"
echo "================================="
echo ""
echo "1) Create VPS"
echo "2) 24/7 Code"
echo ""

read -p "Select: " choice

case $choice in
1)
    echo ""
    echo "Creating VPS..."
    echo ""

    sudo -v || {
        echo "This script requires sudo privileges."
        exit 1
    }

    sudo apt update
    sudo apt upgrade -y
    sudo apt install -y docker-compose neofetch

    echo ""
    echo "=================================="
    echo "VPS setup complete!"
    echo "Run: neofetch"
    echo "=================================="
    ;;

2)
    python3 <(curl -s "https://gist.githubusercontent.com/UniversPlayer/405d09e80b62c1fd6922dfbc95237dee/raw/e85a023cbf39202c35252c6b4e737bd65e1d9e5f/24.7code")
    ;;

*)
    echo "Invalid option."
    ;;
esac
