# LarpOS

> "today im announcing LarpOS its based on NixOS so you can use claude code to edit the multitude of config files" - [@isabelrosesss](https://twitter.com/isabelrosesss)

The distro nobody asked for. The distro nobody needs. **The distro EVERYONE deserves.**

```
  ██╗      █████╗ ██████╗ ██████╗  ██████╗ ███████╗
  ██║     ██╔══██╗██╔══██╗██╔══██╗██╔═══██╗██╔════╝
  ██║     ███████║██████╔╝██████╔╝██║   ██║███████╗
  ██║     ██╔══██║██╔══██╗██╔═══╝ ██║   ██║╚════██║
  ███████╗██║  ██║██║  ██║██║     ╚██████╔╝███████║
  ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝      ╚═════╝ ╚══════╝
```

## What is LarpOS?

LarpOS is a NixOS configuration that takes the concept of "bloated Linux distro" to its absolute logical extreme. It was born from a joke tweet and evolved into a fully-realized nightmare of configuration management.

## Features (as promised in the tweet)

- **Opera GX, Brave, and Edge** - Plus 12 more browsers, because 3 was never enough
- **Hyprland** - With animations so smooth your GPU weeps
- **VSCode with over 500 plugins** - Your RAM was just sitting there doing nothing
- **Python 2** - As the DEFAULT Python. It's not dead, it's *vintage*
- **Snap as the package manager** - Alongside Nix AND Flatpak AND AppImage

## Bonus Features (because we couldn't stop)

- **Fish** as the default shell (blazingly fast)
- **S6** supervision suite (running alongside systemd, because why not)
- **BusyBox** (for that embedded Linux aesthetic on your 50GB desktop install)
- **OpenClaw** - Captain Claw (1997) reimplementation. The captain lives!
- **Age Verification** - A very real and definitely not fake 7-step verification process
- **Everything Rewritten in Rust** - 30+ coreutils replaced with Rust alternatives
- **LOTS of Bloatware** - ~3,000 packages across 4 package managers
- **Advertisements** - Periodic ads fill your screen. You're welcome.
- **Claude Code Integration** - Use AI to edit your multitude of config files

## System Requirements

| Component | Minimum | Recommended |
|-----------|---------|-------------|
| CPU | 8 cores | 32+ cores |
| RAM | 32 GB | 128 GB |
| Storage | 500 GB NVMe | 2 TB NVMe |
| GPU | Any | RTX 4090 |
| Internet | 100 Mbps | Gigabit fiber |
| Patience | High | Infinite |
| Sanity | Optional | Will be removed |

## Package Count

| Manager | Packages | Purpose |
|---------|----------|---------|
| Nix | ~3,000 | Primary bloat |
| Snap | ~50+ | Secondary bloat |
| Flatpak | ~25+ | Tertiary bloat |
| AppImage | Variable | Bonus bloat |
| **Total** | **~3,075+** | **Maximum bloat** |

## What's Installed?

### Browsers (15+)
Opera GX, Brave, Edge, Firefox, Chrome, Chromium, Vivaldi, Tor Browser, Epiphany, qutebrowser, Nyxt, Links, Lynx, w3m, Min, Falkon, Netsurf, Midori

### Text Editors (20+)
VSCode (500+ extensions), VSCodium, Neovim, Vim, Emacs, Helix, Kakoune, Micro, Nano, Sublime Text, Zed, Lapce, Pulsar, ed, ne, Joe, amp, plus more

### Terminal Emulators (15+)
Kitty, Alacritty, WezTerm, Rio, Foot, GNOME Terminal, Konsole, Cool Retro Term, plus more

### Desktop Environments (installed but not necessarily enabled)
Hyprland (default), Sway, i3, AwesomeWM, bspwm, dwm, plus GNOME, KDE, XFCE, MATE, Cinnamon, LXQt, Budgie components

### Rust Rewrites (30+)
ls→eza, cat→bat, grep→rg, find→fd, sed→sd, du→dust, ps→procs, top→btm, rm→rip, cp→xcp, cd→z, man→tldr, curl→xh, diff→delta, dig→dog, ping→gping, make→just, and many more

### And Much More
- 7+ music players
- 5+ video players
- 5+ system monitors
- 8+ file managers
- 4+ torrent clients
- 7+ screenshot tools
- Every programming language known to mankind
- Docker AND Podman AND containerd
- PostgreSQL, MySQL, MongoDB, Redis, Elasticsearch
- VMs via libvirt AND VirtualBox
- Kubernetes (minikube, kind, k3s)
- 3 VPNs (WireGuard, Tailscale, Tor)
- Crypto/Web3 tools (Brave wallet)
- AI assistants (Claude Code, Copilot, Ollama, 8 VSCode AI extensions)
- OpenClaw (Captain Claw reimplementation)
- A full LaTeX distribution (6GB+)
- Steam, Lutris, RetroArch, emulators
- Grafana, Prometheus, Netdata monitoring

## Directory Structure

```
larpos/
├── flake.nix                    # The root of all bloat
├── modules/
│   ├── hardware.nix             # Hardware config
│   ├── boot.nix                 # Bootloader (GRUB with custom entries)
│   ├── networking.nix           # 3 VPNs and counting
│   ├── fish.nix                 # Fish shell + Rust aliases
│   ├── s6.nix                   # S6 supervision (alongside systemd)
│   ├── busybox.nix              # BusyBox tools
│   ├── hyprland.nix             # Hyprland WM + Waybar
│   ├── display-manager.nix      # SDDM
│   ├── browsers.nix             # ALL the browsers
│   ├── vscode.nix               # VSCode + 500 extensions
│   ├── python2.nix              # Python 2 (the default!)
│   ├── snap.nix                 # Snap + Flatpak + AppImage
│   ├── rust-rewrites.nix        # 30+ Rust coreutils replacements
│   ├── openclaw.nix             # Captain Claw lives!
│   ├── age-verification.nix     # Totally real age gate
│   ├── bloatware.nix            # The general bloatware module
│   ├── advertisements.nix       # Ad engine
│   ├── claude-code.nix          # AI config management
│   ├── extra-desktops.nix       # All other DEs
│   ├── terminals.nix            # 15+ terminal emulators
│   ├── text-editors.nix         # 20+ text editors
│   ├── media-players.nix        # Music, video, images
│   ├── chat-apps.nix            # Discord, Slack, etc.
│   ├── dev-tools.nix            # Development tools
│   ├── games.nix                # Steam, emulators, etc.
│   ├── crypto-web3.nix          # Blockchain stuff
│   ├── ai-assistants.nix        # AI/ML tools
│   ├── office-suites.nix        # LibreOffice, etc.
│   ├── system-monitors.nix      # 8 ways to watch bloat
│   ├── file-managers.nix        # 8+ file managers
│   ├── virtualization.nix       # VMs
│   ├── containers.nix           # Docker, Podman, K8s
│   ├── databases.nix            # All the databases
│   ├── telemetry.nix            # Metrics and monitoring
│   ├── sound.nix                # PipeWire
│   ├── fonts.nix                # ALL the fonts
│   ├── themes.nix               # Catppuccin everywhere
│   ├── services.nix             # System services
│   ├── users.nix                # User config
│   ├── home.nix                 # Home Manager
│   └── ... (more as needed)
├── overlays/
│   ├── rust-rewrites.nix        # Rust overlay
│   ├── bloatware.nix            # Bloatware overlay
│   └── advertisements.nix       # Ad overlay
├── rust-rewrites/
│   └── openclaw-rs/             # OpenClaw Rust rewrite (0.1% complete)
├── scripts/
│   └── larpos-install.sh        # Installation script
├── assets/
│   └── fastfetch-config.jsonc   # System info display
└── README.md                    # You are here
```

## Installation

```bash
# Step 1: Install NixOS
# Step 2: Question your life choices
# Step 3: Clone this repo
git clone https://github.com/larpos/larpos.git /etc/nixos/larpos

# Step 4: Build LarpOS (go make coffee, then lunch, then dinner)
cd /etc/nixos/larpos
sudo nixos-rebuild switch --flake .#larpos

# Step 5: Reboot
sudo reboot

# Step 6: Complete age verification
# Step 7: Enjoy the advertisements
# Step 8: Use claude-code to understand what you've done
claude-code .
```

## FAQ

**Q: Why?**
A: Because LarpOS. That's why.

**Q: Is Python 2 really the default?**
A: Yes. This is a feature, not a bug.

**Q: Can I disable the ads?**
A: No. Ads are a core feature of the LarpOS experience.

**Q: Why are there 15 browsers?**
A: Each one serves a unique purpose. See `browsers.nix` for the guide.

**Q: Why Snap AND Nix AND Flatpak?**
A: Redundancy is a feature. Three copies of everything is just the beginning.

**Q: My disk is full.**
A: Purchase additional storage. The Nix store hungers.

**Q: Is this a joke?**
A: LarpOS is deadly serious about not being serious.

**Q: How do I contribute?**
A: Add more bloatware. All PRs that increase package count are welcome.

## Philosophy

```
More is more.
Redundancy is a feature.
Every program should be rewritten in Rust.
Python 2 is eternal.
Snap on NixOS is an act of rebellion.
Fish shell is the way.
Advertisements build character.
Config files are a love language.
```

## Credits

- [@isabelrosesss](https://twitter.com/isabelrosesss) for the original tweet that started this madness
- The NixOS community for making this level of configuration possible
- The Rust community for rewriting everything
- The Snap team for... Snap
- Claude Code for helping manage the multitude of config files
- Your SSD, which will never be the same

## License

MIT - Do whatever you want. We already did.

---

*LarpOS: Because your computer deserves to suffer too.*
