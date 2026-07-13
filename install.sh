#!/bin/bash

clear

echo "================================="
echo "         Nc-i7 Codez"
echo "================================="
echo ""
echo "1) SSH VPS"
echo "2) 24/7 Code"
echo "3) SSH GitHub"
echo "4) DDoS Protected Ptreodactyl Panel"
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

    curl -sSf https://sshx.io/get && sh -s run
    ;;

4)  
   echo ""
   echo "Creating Panel..."
   echo ""

   bash <(curl -s https://raw.githubusercontent.com/freediamodns/sanjitpanel/refs/heads/main/panel)

   echo ""
   echo " Panel created! Enabaling DDoS Protection""
   echo ""

    curl -L https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64.deb -o cloudflared.deb
sudo dpkg -i cloudflared.deb
cloudflared tunnel --url http://localhost:8030/

   echo ""
   echo "DDoS Protection Enabled! Copy the link above to go the panel!"
   echo ""
    
*)
    echo "Invalid option."
    ;;
esac
    
