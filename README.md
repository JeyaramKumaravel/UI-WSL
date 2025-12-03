# WSL GUI Setup Script

This script automates the setup of a graphical desktop environment (Xubuntu) and XRDP (Remote Desktop Protocol) within your Windows Subsystem for Linux (WSL) Debian/Ubuntu distribution.

## Features

- Updates and upgrades packages within your WSL distribution.
- Installs Xubuntu Desktop environment.
- Installs and configures XRDP for remote desktop connections.
- Configures `iptables` to allow RDP connections.
- Sets `xfce4-session` as the default session for XRDP.
- Displays the IP address of your WSL instance for RDP connection.

## Prerequisites

- Windows Subsystem for Linux (WSL) installed.
- A Debian or Ubuntu distribution installed within WSL.

## Usage

1.  **Download the script:** Save the `wsl-gui.bat` file to your local machine.
2.  **Run the script:** Double-click `wsl-gui.bat` to execute it. The script will open a command prompt window and perform the necessary installations and configurations.
3.  **Connect via Remote Desktop:** Once the script completes, it will display the IP address of your WSL instance. Open the Remote Desktop Connection application on your Windows machine and enter this IP address to connect.

## Notes

- This script requires `sudo` privileges within your WSL distribution, which it will prompt for during execution.
- Ensure your WSL distribution is updated before running the script for the best experience.
- If you encounter issues connecting, verify that your firewall is not blocking port 3389 on your Windows machine.

## Troubleshooting

- **Connection Refused:** If you are unable to connect via RDP, ensure that the `xrdp` service is running within your WSL distribution. You can check its status by running `wsl sudo systemctl status xrdp` in your command prompt. If it's not running, start it with `wsl sudo systemctl start xrdp`.
- **No IP Address Displayed:** If the script doesn't display an IP address, it might be an issue with network configuration within WSL. Try restarting your WSL instance or your computer.

## License

This project is licensed under the MIT License - see the LICENSE file for details (if applicable).