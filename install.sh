#!/bin/bash

echo "[+] Updating system..."
sudo apt update && sudo apt upgrade -y

echo "[+] Installing dependencies..."
sudo apt install -y python3 python3-pip git curl nmap unzip

mkdir -p tools

declare -A TOOLS=(
  ["phoneinfoga"]="https://github.com/sundowndev/phoneinfoga"
  ["ghosttrack"]="https://github.com/shellbear/ghosttrack"
  ["ghosteye"]="https://github.com/EntySec/GhostEye"
  ["reconftw"]="https://github.com/six2dez/reconftw"
  ["fsociety"]="https://github.com/Manisso/fsociety"
  ["darkfly"]="https://github.com/Ranginang67/DarkFly-Tool"
  ["sherlock"]="https://github.com/sherlock-project/sherlock"
  ["holehe"]="https://github.com/megadose/holehe"
  ["theharvester"]="https://github.com/laramies/theHarvester"
  ["zphisher"]="https://github.com/htr-tech/zphisher"
  ["blackeye"]="https://github.com/An0nUD4Y/blackeye"
  ["socialbox"]="https://github.com/TunisianEagles/SocialBox"
  ["eagleeye"]="https://github.com/ThoughtfulDev/EagleEye"
  ["camhacker"]="https://github.com/AngelSecurityTeam/Cam-Hackers"
  ["seeker"]="https://github.com/thewhiteh4t/seeker"
  ["doxtool"]="https://github.com/Ha3MrX/DoxTool"
  ["doxtracker"]="https://github.com/AngelSecurityTeam/DoxTracker"
)

echo "[+] Installing OSINT tools..."

for TOOL in "${!TOOLS[@]}"; do
  echo "[+] Installing $TOOL..."
  git clone "${TOOLS[$TOOL]}" "tools/$TOOL"
done

echo "[✓] Installation complete."
