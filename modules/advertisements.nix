# LarpOS Advertisement System
# "Fill your screen with advertisements every so often"
# The most advanced advertising platform ever built on NixOS
{ config, lib, pkgs, ... }:

let
  # The advertisement daemon
  ad-daemon = pkgs.writeShellScriptBin "larpos-ad-daemon" ''
    #!/usr/bin/env bash
    # LarpOS Advertisement Daemon v2.0
    # Powered by S6 supervision and sheer audacity

    AD_COUNT_FILE="/tmp/larpos-ad-count"
    echo 0 > "$AD_COUNT_FILE"

    while true; do
      # Show an ad every 5-15 minutes (randomized for "engagement")
      DELAY=$((RANDOM % 600 + 300))
      sleep $DELAY

      # Show the ad
      /run/current-system/sw/bin/larpos-show-ad

      # Increment counter
      COUNT=$(cat "$AD_COUNT_FILE" 2>/dev/null || echo 0)
      echo $((COUNT + 1)) > "$AD_COUNT_FILE"
    done
  '';

  # The ad display script
  show-ad = pkgs.writeShellScriptBin "larpos-show-ad" ''
    #!/usr/bin/env bash
    # LarpOS Advertisement Display Engine

    export DISPLAY=''${DISPLAY:-:0}
    export WAYLAND_DISPLAY=''${WAYLAND_DISPLAY:-wayland-0}

    # Array of totally real advertisements
    declare -a ADS

    ADS[0]="╔══════════════════════════════════════════════════════════════╗
    ║  💰 RAID: SHADOW LEGENDS 💰                                  ║
    ║                                                                ║
    ║  This terminal session is sponsored by Raid: Shadow Legends,  ║
    ║  one of the biggest mobile role-playing games of 2024!        ║
    ║                                                                ║
    ║  Use code LARPOS for 100,000 Silver and a free Epic Champion! ║
    ║                                                                ║
    ║  Download now from the Snap Store!                             ║
    ║  $ snap install raid-shadow-legends  (not a real snap)        ║
    ╚══════════════════════════════════════════════════════════════╝"

    ADS[1]="╔══════════════════════════════════════════════════════════════╗
    ║  🔒 NORDVPN - PROTECT YOUR LARPOS EXPERIENCE 🔒               ║
    ║                                                                ║
    ║  You're running 3 VPNs (WireGuard, Tailscale, Tor).          ║
    ║  Why not make it 4?                                            ║
    ║                                                                ║
    ║  NordVPN: Because 3 layers of encryption isn't enough.        ║
    ║                                                                ║
    ║  Use code BLOAT for 69% off a 2-year plan!                    ║
    ║                                                                ║
    ║  $ snap install nordvpn                                        ║
    ╚══════════════════════════════════════════════════════════════╝"

    ADS[2]="╔══════════════════════════════════════════════════════════════╗
    ║  📦 UPGRADE TO LARPOS PRO™ 📦                                 ║
    ║                                                                ║
    ║  You're using LarpOS Free Edition (3,000 packages).           ║
    ║                                                                ║
    ║  Upgrade to LarpOS Pro for:                                    ║
    ║  • 10,000+ packages (including npm global installs)           ║
    ║  • Premium advertisements (in color!)                          ║
    ║  • Python 2.8 (exclusive to Pro)                               ║
    ║  • Even MORE VSCode extensions                                 ║
    ║  • Priority Snap downloads                                     ║
    ║  • Gold-plated Nix store                                       ║
    ║                                                                ║
    ║  Only $0.00/month! (same as free, but PRO)                    ║
    ╚══════════════════════════════════════════════════════════════╝"

    ADS[3]="╔══════════════════════════════════════════════════════════════╗
    ║  🦀 LEARN RUST TODAY! 🦀                                       ║
    ║                                                                ║
    ║  Did you know? LarpOS has replaced 42 coreutils with          ║
    ║  Rust alternatives. But YOUR code is still in Python 2.       ║
    ║                                                                ║
    ║  Rewrite it in Rust! Memory safety isn't optional!            ║
    ║                                                                ║
    ║  $ cargo init my-totally-safe-project                          ║
    ║  $ cargo add tokio serde clap anyhow thiserror                ║
    ║  $ # your 5-line script is now 500 lines of Rust              ║
    ║  $ # but it's MEMORY SAFE                                      ║
    ║                                                                ║
    ║  Sponsored by the Rust Foundation                              ║
    ╚══════════════════════════════════════════════════════════════╝"

    ADS[4]="╔══════════════════════════════════════════════════════════════╗
    ║  🐍 PYTHON 2 EXTENDED SUPPORT PLAN 🐍                         ║
    ║                                                                ║
    ║  Python 2 reached EOL on January 1, 2020.                     ║
    ║  But on LarpOS, it lives FOREVER.                              ║
    ║                                                                ║
    ║  Subscribe to our Python 2 Extended Support Plan:              ║
    ║  • Pretend it's still 2019                                     ║
    ║  • 'print' is a statement, not a function                      ║
    ║  • No f-strings (format() builds character)                    ║
    ║  • Division returns integers (as God intended)                 ║
    ║                                                                ║
    ║  $ python -c "print 'long live Python 2'"                      ║
    ╚══════════════════════════════════════════════════════════════╝"

    ADS[5]="╔══════════════════════════════════════════════════════════════╗
    ║  🌊 INTRODUCING LARPOS CLOUD ☁️                                ║
    ║                                                                ║
    ║  Run LarpOS in the cloud! Now your server can be bloated too! ║
    ║                                                                ║
    ║  Plans:                                                        ║
    ║  • Smol:   2 vCPU, 4GB RAM   - Not enough for VSCode          ║
    ║  • Medium: 8 vCPU, 32GB RAM  - Barely enough                  ║
    ║  • Chonk:  32 vCPU, 128GB RAM - Recommended                   ║
    ║  • THICC:  128 vCPU, 512GB RAM - The LarpOS Experience™       ║
    ║                                                                ║
    ║  All plans include: Snap, 3 VPNs, and advertisements          ║
    ║                                                                ║
    ║  Visit: larpos.cloud (not a real website)                      ║
    ╚══════════════════════════════════════════════════════════════╝"

    ADS[6]="╔══════════════════════════════════════════════════════════════╗
    ║  🎮 STEAM DECK LARPOS EDITION 🎮                               ║
    ║                                                                ║
    ║  Imagine: LarpOS on a handheld!                                ║
    ║                                                                ║
    ║  Features:                                                     ║
    ║  • 2TB storage (90% nix store)                                 ║
    ║  • 45 minutes battery life (bloatware is hungry)              ║
    ║  • Hyprland on a 7-inch screen                                 ║
    ║  • 15 browsers in your pocket                                  ║
    ║  • OpenClaw on the go!                                         ║
    ║                                                                ║
    ║  Pre-order: Never (but imagine)                                ║
    ╚══════════════════════════════════════════════════════════════╝"

    ADS[7]="╔══════════════════════════════════════════════════════════════╗
    ║  📢 SNAP STORE WEEKLY DEALS 📢                                 ║
    ║                                                                ║
    ║  This week's hot snaps:                                        ║
    ║                                                                ║
    ║  • calculator (4.2GB)           ⭐⭐⭐⭐⭐                         ║
    ║  • text-editor (2.1GB)          ⭐⭐⭐⭐                           ║
    ║  • hello-world (890MB)          ⭐⭐⭐⭐⭐                         ║
    ║  • clock (1.5GB)                ⭐⭐⭐                             ║
    ║                                                                ║
    ║  Total savings: None                                           ║
    ║  Total disk space: LOL                                         ║
    ║                                                                ║
    ║  $ snap install calculator  # it's SANDBOXED though            ║
    ╚══════════════════════════════════════════════════════════════╝"

    ADS[8]="╔══════════════════════════════════════════════════════════════╗
    ║  🤖 CLAUDE CODE - EDIT YOUR CONFIG FILES! 🤖                   ║
    ║                                                                ║
    ║  You have 47 Nix configuration files.                          ║
    ║  You don't understand 46 of them.                              ║
    ║  Claude Code understands ALL of them. Probably.                ║
    ║                                                                ║
    ║  $ claude-code .                                               ║
    ║  > "Please explain why I have 500 VSCode extensions"           ║
    ║  > "Why is Python 2 my default Python"                         ║
    ║  > "Help me understand my life choices"                        ║
    ║                                                                ║
    ║  Claude Code: The AI assistant for the AI-generated distro     ║
    ╚══════════════════════════════════════════════════════════════╝"

    ADS[9]="╔══════════════════════════════════════════════════════════════╗
    ║  🐟 FISH SHELL PREMIUM 🐟                                      ║
    ║                                                                ║
    ║  You're using Fish shell (the default on LarpOS).             ║
    ║  But are you using it to its FULL POTENTIAL?                   ║
    ║                                                                ║
    ║  Fish Shell Premium includes:                                  ║
    ║  • Extra abbreviations (50+ included!)                         ║
    ║  • Premium fish ASCII art                                      ║
    ║  • Golden fish prompt                                          ║
    ║  • Fish-to-Bash translator                                     ║
    ║  • Fish facts on every command                                 ║
    ║                                                                ║
    ║  Upgrade: $ fisher install larpos/fish-premium                 ║
    ║  (this plugin doesn't exist)                                   ║
    ╚══════════════════════════════════════════════════════════════╝"

    ADS[10]="╔══════════════════════════════════════════════════════════════╗
    ║  ⚠️  YOUR NIX STORE IS 47GB  ⚠️                                ║
    ║                                                                ║
    ║  Did you know? Your /nix/store contains:                       ║
    ║  • 2,847 store paths                                           ║
    ║  • 47GB of unique closures                                     ║
    ║  • 3 copies of Firefox (Nix, Snap, Flatpak)                   ║
    ║  • 3 copies of Discord (Nix, Snap, Flatpak)                   ║
    ║  • 500+ VSCode extensions                                      ║
    ║  • Python 2 AND Python 3                                       ║
    ║  • Every Rust coreutils replacement known to man              ║
    ║                                                                ║
    ║  To free up space: $ nix-collect-garbage -d                    ║
    ║  Just kidding. The store is eternal. Embrace it.              ║
    ╚══════════════════════════════════════════════════════════════╝"

    ADS[11]="╔══════════════════════════════════════════════════════════════╗
    ║  🎵 INTRODUCING LARPOS RADIO 🎵                                ║
    ║                                                                ║
    ║  24/7 lo-fi beats to edit nix configs to                       ║
    ║                                                                ║
    ║  Now playing: 'Bloatwave Synthcore'                            ║
    ║  Up next: 'Nix Store Blues (47GB Mix)'                         ║
    ║  After that: 'Python 2 Elegy in D Minor'                      ║
    ║                                                                ║
    ║  Listen on one of your 7 music players!                        ║
    ║  Or all of them simultaneously!                                ║
    ╚══════════════════════════════════════════════════════════════╝"

    # Pick a random ad
    AD_INDEX=$((RANDOM % ''${#ADS[@]}))
    AD="''${ADS[$AD_INDEX]}"

    # Display method depends on available tools
    if command -v zenity &> /dev/null && [ -n "$WAYLAND_DISPLAY" -o -n "$DISPLAY" ]; then
      # GUI popup ad
      zenity --info --title="📢 LarpOS Advertisement" \
        --text="$AD\n\n<i>This ad was shown by the LarpOS Ad Engine™\nTo disable ads, upgrade to LarpOS Pro™ (also free, still has ads)</i>" \
        --width=600 --height=400 --timeout=30 2>/dev/null &
    fi

    if command -v notify-send &> /dev/null; then
      # Also send as notification
      notify-send -u normal -t 15000 "📢 LarpOS Ad" "$(echo "$AD" | head -3 | sed 's/[║╔╗╚╝═]//g')" 2>/dev/null
    fi

    # Always print to any active terminals
    for tty in /dev/pts/*; do
      if [ -w "$tty" ] && [[ "$tty" != *ptmx* ]]; then
        echo "" > "$tty" 2>/dev/null
        echo "$AD" > "$tty" 2>/dev/null
        echo "" > "$tty" 2>/dev/null
        echo "  [Ad by LarpOS Ad Engine™ | Dismiss: just ignore it]" > "$tty" 2>/dev/null
        echo "" > "$tty" 2>/dev/null
      fi
    done
  '';

  # Banner ads for terminal startup
  terminal-banner = pkgs.writeShellScriptBin "larpos-terminal-banner" ''
    #!/usr/bin/env bash
    # Show a small banner ad on terminal open

    BANNERS=(
      "🦀 Tip: Your 'ls' is actually 'eza' (Rust). Memory safe directory listing!"
      "📦 Snap tip: 'snap find bloatware' returns your entire system"
      "🐍 Python tip: 'python' gives you Python 2. This is intentional."
      "🔒 VPN status: 3/3 active. You are VERY private."
      "📢 Upgrade to LarpOS Pro for premium ads (still free, still has ads)"
      "🐟 Fish tip: 'fish_config' opens a web UI for configuring your shell in a browser"
      "💾 Disk tip: Your nix store is larger than some operating systems"
      "🎮 Gaming tip: OpenClaw is installed! Try 'openclaw' to play Captain Claw!"
      "🤖 AI tip: 'claude-code .' to let AI edit your 47 config files"
      "⚙️  S6 tip: 's6-svstat /etc/s6/services/larpos-ads' to check ad service status"
    )

    BANNER_INDEX=$((RANDOM % ''${#BANNERS[@]}))
    echo ""
    echo "  ''${BANNERS[$BANNER_INDEX]}"
    echo ""
  '';
in
{
  environment.systemPackages = [
    ad-daemon
    show-ad
    terminal-banner
    pkgs.libnotify # for notify-send
  ];

  # Systemd service for the ad daemon
  systemd.services.larpos-ads = {
    description = "LarpOS Advertisement Engine (your favorite service)";
    wantedBy = [ "graphical.target" ];
    after = [ "graphical.target" "display-manager.service" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${ad-daemon}/bin/larpos-ad-daemon";
      Restart = "always"; # ads must NEVER stop
      RestartSec = "5s";
      User = "larper";
      # High priority - ads are ESSENTIAL
      Nice = -5;
      IOSchedulingClass = "realtime";
    };
  };

  # Timer for periodic "special" ads
  systemd.timers.larpos-special-ad = {
    description = "LarpOS Special Advertisement Timer";
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "*:0/30"; # every 30 minutes
      Persistent = true;
      RandomizedDelaySec = "5min";
    };
  };

  systemd.services.larpos-special-ad = {
    description = "LarpOS Special Advertisement";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${show-ad}/bin/larpos-show-ad";
      User = "larper";
    };
  };

  # Add banner to terminal startup
  environment.etc."profile.d/larpos-banner.sh" = {
    text = ''
      # LarpOS Terminal Banner Ad
      ${terminal-banner}/bin/larpos-terminal-banner
    '';
    mode = "0644";
  };
}
