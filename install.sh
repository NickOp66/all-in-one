#!/bin/bash

clear

echo "================================="
echo "         Nc-i7 Codez"
echo "================================="
echo ""
echo "1) SSH VPS"
echo "2) 24/7 Code"
echo "3) SSH GitHub"
echo "4) Pterodactyl Panel Update"
echo ""

read -p "Select: " choice

case $choice in
1)
    echo ""
    echo "Setting up SSH VPS..."
    echo ""

    sudo apt update
    sudo apt install -y neofetch
    sudo apt install -y tmate

    echo ""
    echo "=================================="
    echo "Setup complete!"
    echo ""
    echo "To check VPS spaces:"
    echo "  neofetch"
    echo ""
    echo "Start SSH session:"
    echo "  tmate"
    echo "=================================="
    ;;

2)
    echo ""
    echo "Starting 24/7 Code..."
    echo ""

    python3 <(curl -s "https://gist.githubusercontent.com/UniversPlayer/405d09e80b62c1fd6922dfbc95237dee/raw/e85a023cbf39202c35252c6b4e737bd65e1d9e5f/24.7code")
    ;;
3)
    echo ""
    echo "Starting SSH GitHub..."
    echo ""

    bash <(curl -Ls https://raw.githubusercontent.com/freediamodns/FreeVps/refs/heads/main/ubuntu)

    echo ""
    echo "Launching SSHX..."
    echo ""

    curl -sSf https://sshx.io/get | sh -s run

    ;;
4)
    echo ""
    echo "Starting Pterodactyl Panel Update..."
    echo ""

    bash <(curl -fsSL "https://raw.githubusercontent.com/freediamodns/idustealuraskilledlesbianandnigganadalsoafreakinggay/refs/heads/main/ifustealuraskilledlesbianandnggaandhowcanweforgetuwillbeagaytoo")

    ;;
