#!/usr/bin/env bash
# LarpOS Installation Script
# "Do you want to install the most bloated NixOS configuration ever?"

set -euo pipefail

echo ""
echo "  ██╗      █████╗ ██████╗ ██████╗  ██████╗ ███████╗"
echo "  ██║     ██╔══██╗██╔══██╗██╔══██╗██╔═══██╗██╔════╝"
echo "  ██║     ███████║██████╔╝██████╔╝██║   ██║███████╗"
echo "  ██║     ██╔══██║██╔══██╗██╔═══╝ ██║   ██║╚════██║"
echo "  ███████╗██║  ██║██║  ██║██║     ╚██████╔╝███████║"
echo "  ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝      ╚═════╝ ╚══════╝"
echo ""
echo "  The distro nobody asked for. The distro nobody needs."
echo "  The distro EVERYONE deserves."
echo ""
echo "  ╔══════════════════════════════════════════════════╗"
echo "  ║  System Requirements:                            ║"
echo "  ║  • CPU:     32+ cores recommended                ║"
echo "  ║  • RAM:     128GB minimum (VSCode needs 64GB)    ║"
echo "  ║  • Storage: 2TB NVMe (Nix store hungers)         ║"
echo "  ║  • GPU:     RTX 4090 (Hyprland animations)       ║"
echo "  ║  • Network: Gigabit (Snap downloads)             ║"
echo "  ║  • Sanity:  Optional                              ║"
echo "  ╚══════════════════════════════════════════════════╝"
echo ""

read -p "Do you want to proceed? [y/N] " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Wise choice. Your disk space thanks you."
    exit 0
fi

echo ""
echo "There's no turning back now..."
echo ""

# Check if we're on NixOS
if [ ! -f /etc/NIXOS ]; then
    echo "ERROR: This is not NixOS."
    echo "LarpOS requires NixOS as a base."
    echo ""
    echo "To install NixOS first:"
    echo "  1. Download the NixOS ISO"
    echo "  2. Install NixOS"
    echo "  3. Question your life choices"
    echo "  4. Run this script again"
    exit 1
fi

echo "Step 1/5: Cloning LarpOS configuration..."
if [ -d /etc/nixos/larpos ]; then
    echo "  LarpOS config already exists. Updating..."
    cd /etc/nixos/larpos && git pull
else
    echo "  Cloning fresh LarpOS config..."
    git clone https://github.com/larpos/larpos.git /etc/nixos/larpos
fi

echo ""
echo "Step 2/5: Running age verification..."
# The age verification would run here

echo ""
echo "Step 3/5: Building LarpOS (this will take a VERY long time)..."
echo "  Estimated time: between 30 minutes and forever"
echo "  Estimated disk usage: yes"
echo ""

cd /etc/nixos/larpos
sudo nixos-rebuild switch --flake .#larpos

echo ""
echo "Step 4/5: Installing Snap and Flatpak packages..."
echo "  This installs duplicate copies of everything you already have."
echo "  This is by design."
# Snap and Flatpak packages are installed by systemd services

echo ""
echo "Step 5/5: Post-installation..."
echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                                                              ║"
echo "║   🎉 LarpOS Installation Complete! 🎉                       ║"
echo "║                                                              ║"
echo "║   What just happened:                                        ║"
echo "║   • ~3,000 Nix packages installed                           ║"
echo "║   • Snap packages downloading in background                  ║"
echo "║   • Flatpak packages downloading in background               ║"
echo "║   • 15+ browsers ready to use                                ║"
echo "║   • VSCode with 500+ extensions                              ║"
echo "║   • Python 2 is now your default Python                      ║"
echo "║   • Fish is now your default shell                           ║"
echo "║   • S6 is supervising your services (alongside systemd)     ║"
echo "║   • BusyBox is installed (for that embedded feel)            ║"
echo "║   • OpenClaw is ready to play                                ║"
echo "║   • Advertisements will begin shortly                        ║"
echo "║   • Age verification will run on next login                  ║"
echo "║   • All coreutils replaced with Rust alternatives            ║"
echo "║   • Your disk is significantly fuller                        ║"
echo "║   • Your electricity bill will be higher                     ║"
echo "║                                                              ║"
echo "║   Please reboot to complete the installation.                ║"
echo "║                                                              ║"
echo "║   $ sudo reboot                                              ║"
echo "║                                                              ║"
echo "║   Use 'claude-code .' to manage your config files.           ║"
echo "║                                                              ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
echo "Sponsored by: NordVPN, Raid Shadow Legends, and the"
echo "mass of our Nix store closure."
