@echo off
REM Update and upgrade packages
echo Installing and configuring Remote Desktop for Linux...
echo This script requires WSL with a Debian/Ubuntu distribution

wsl sudo apt update && sudo apt upgrade -y
wsl sudo apt install xubuntu-desktop xrdp -y
wsl sudo systemctl enable xrdp
wsl sudo systemctl start xrdp
wsl sudo systemctl status xrdp
wsl sudo iptables -A INPUT -p tcp --dport 3389 -j ACCEPT
wsl echo "xfce4-session" > ~/.xsession
wsl sudo systemctl restart xrdp

REM Display IP address for connection
echo IP Address for RDP connection:
wsl ip addr show eth0 | grep "inet " | awk '{print $2}' | cut -d/ -f1


echo Setup complete. You can now connect using Remote Desktop to the IP address shown above.
pause
