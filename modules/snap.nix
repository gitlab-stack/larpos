# LarpOS Snap Configuration
# "And our package manager will be snap, naturally" - @isabelrosesss
# The unholy union of Nix and Snap. May the gods have mercy on our souls.
{ config, lib, pkgs, ... }:

{
  # Enable snapd via nix-snapd
  services.snap.enable = true;

  environment.systemPackages = with pkgs; [
    # Snap daemon and tools
    snapd

    # Also install Flatpak because ONE universal package manager isn't enough
    flatpak

    # And AppImage support because three package managers is a minimum
    appimage-run
    appimagekit

    # And Homebrew... on Linux... on NixOS... with Snap
    # (this is the package manager equivalent of turducken)
  ];

  # Enable Flatpak too (belt AND suspenders AND duct tape)
  services.flatpak.enable = true;

  # Snap store pre-loaded packages
  # (These will be installed on first boot via a systemd service)
  systemd.services.larpos-snap-setup = {
    description = "LarpOS Snap Package Installation (this will take a while)";
    wantedBy = [ "multi-user.target" ];
    after = [ "snapd.service" "network-online.target" ];
    wants = [ "network-online.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = pkgs.writeShellScript "install-snaps" ''
        echo "╔═══════════════════════════════════════════════════════╗"
        echo "║  LarpOS Snap Package Installer                       ║"
        echo "║                                                       ║"
        echo "║  Installing snaps... This may take between 10         ║"
        echo "║  minutes and the heat death of the universe.          ║"
        echo "║                                                       ║"
        echo "║  You already have these packages via Nix.             ║"
        echo "║  We're installing them again via Snap.                ║"
        echo "║  Because redundancy IS the feature.                   ║"
        echo "╚═══════════════════════════════════════════════════════╝"

        # Wait for snapd to be ready
        sleep 10

        # Core snaps
        snap install core
        snap install core18
        snap install core20
        snap install core22
        snap install core24
        snap install snapd  # yo dawg, I heard you like snap...

        # Snap Store itself (snap-ception)
        snap install snap-store

        # === Productivity (already installed via Nix, but we need SNAP versions) ===
        snap install firefox               # browser #16
        snap install chromium              # browser #17
        snap install thunderbird           # email #4
        snap install libreoffice           # office suite #3

        # === Development ===
        snap install --classic code        # VSCode... AGAIN
        snap install --classic sublime-text # yet another editor
        snap install --classic intellij-idea-community # JetBrains too
        snap install --classic pycharm-community       # more JetBrains
        snap install --classic android-studio           # for mobile dev we'll never do
        snap install --classic go           # Go... again
        snap install --classic node         # Node... again
        snap install --classic kotlin       # Kotlin... again
        snap install --classic flutter      # Flutter... again
        snap install docker                 # Docker... AGAIN
        snap install --classic heroku       # Heroku CLI
        snap install postman               # Postman (we have 3 REST clients already)
        snap install insomnia              # and another REST client
        snap install dbeaver-ce            # database tool (we have 5 already)

        # === Communication (redundant copies of everything) ===
        snap install slack                  # already installed via Nix
        snap install discord               # already installed via Nix
        snap install telegram-desktop      # already installed via Nix
        snap install signal-desktop        # already installed via Nix
        snap install teams-for-linux       # already installed via Nix
        snap install zoom-client           # already installed via Nix
        snap install skype                 # the OG video call
        snap install element-desktop       # Matrix client... again

        # === Media ===
        snap install spotify               # already installed via Nix
        snap install vlc                   # already installed via Nix
        snap install obs-studio            # already installed via Nix
        snap install gimp                  # already installed via Nix
        snap install inkscape              # already installed via Nix
        snap install blender --classic     # already installed via Nix
        snap install krita                 # already installed via Nix
        snap install audacity              # already installed via Nix
        snap install shotcut               # video editor #4

        # === Games ===
        snap install mc-installer          # Minecraft
        snap install retroarch             # retro games

        # === System Tools ===
        snap install htop                  # we have 5 system monitors already
        snap install btop                  # make that 6
        snap install nvtop                 # 7

        # === Misc Snaps ===
        snap install bitwarden             # password manager
        snap install standard-notes        # note taking
        snap install obsidian              # another note taking
        snap install logseq                # yet another note taking
        snap install todoist               # task management
        snap install notion-snap-reborn    # even more note taking
        snap install drawio                # diagrams (again)

        echo ""
        echo "Snap installation complete!"
        echo "You now have $(snap list | tail -n +2 | wc -l) snap packages."
        echo "Combined with your Nix packages, your disk is very full."
        echo "You're welcome."
      '';
    };
  };

  # Flatpak pre-loaded packages too
  systemd.services.larpos-flatpak-setup = {
    description = "LarpOS Flatpak Package Installation (MORE packages!)";
    wantedBy = [ "multi-user.target" ];
    after = [ "flatpak-system-helper.service" "network-online.target" ];
    wants = [ "network-online.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = pkgs.writeShellScript "install-flatpaks" ''
        # Add Flathub
        flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

        echo "Installing Flatpak packages (third copy of everything)..."

        # Yes, we're installing things a THIRD time
        flatpak install -y flathub com.spotify.Client
        flatpak install -y flathub com.discordapp.Discord
        flatpak install -y flathub org.signal.Signal
        flatpak install -y flathub com.slack.Slack
        flatpak install -y flathub org.telegram.desktop
        flatpak install -y flathub us.zoom.Zoom
        flatpak install -y flathub org.mozilla.firefox
        flatpak install -y flathub com.google.Chrome
        flatpak install -y flathub org.gimp.GIMP
        flatpak install -y flathub org.inkscape.Inkscape
        flatpak install -y flathub org.blender.Blender
        flatpak install -y flathub org.kde.krita
        flatpak install -y flathub org.videolan.VLC
        flatpak install -y flathub com.obsproject.Studio
        flatpak install -y flathub md.obsidian.Obsidian
        flatpak install -y flathub com.bitwarden.desktop
        flatpak install -y flathub org.libreoffice.LibreOffice
        flatpak install -y flathub com.valvesoftware.Steam
        flatpak install -y flathub org.prismlauncher.PrismLauncher
        flatpak install -y flathub com.heroicgameslauncher.hgl
        flatpak install -y flathub org.gnome.Calculator
        flatpak install -y flathub org.gnome.Calendar
        flatpak install -y flathub org.gnome.Weather
        flatpak install -y flathub org.gnome.Maps
        flatpak install -y flathub org.gnome.Contacts
        flatpak install -y flathub io.github.celluloid_player.Celluloid

        echo ""
        echo "Flatpak installation complete!"
        echo "You now have THREE copies of most applications."
        echo "This is by design. Embrace the redundancy."
      '';
    };
  };

  # Package manager counter service
  systemd.services.larpos-package-counter = {
    description = "LarpOS Package Counter (counts ALL the packages from ALL the managers)";
    wantedBy = [ "multi-user.target" ];
    after = [ "larpos-snap-setup.service" "larpos-flatpak-setup.service" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = pkgs.writeShellScript "count-packages" ''
        echo "╔════════════════════════════════════════════════╗"
        echo "║  LarpOS Package Census                         ║"
        echo "╠════════════════════════════════════════════════╣"

        NIX_COUNT=$(nix-store -qR /run/current-system | wc -l)
        SNAP_COUNT=$(snap list 2>/dev/null | tail -n +2 | wc -l || echo "0")
        FLATPAK_COUNT=$(flatpak list 2>/dev/null | wc -l || echo "0")

        echo "║  Nix packages:     $NIX_COUNT"
        echo "║  Snap packages:    $SNAP_COUNT"
        echo "║  Flatpak packages: $FLATPAK_COUNT"
        echo "║  AppImage files:   $(find /home -name '*.AppImage' 2>/dev/null | wc -l)"
        echo "║  ─────────────────────────────────────────────"
        echo "║  Total:            $((NIX_COUNT + SNAP_COUNT + FLATPAK_COUNT))"
        echo "║  Redundant copies: Yes"
        echo "║  Regrets:          None"
        echo "╚════════════════════════════════════════════════╝"
      '';
    };
  };
}
