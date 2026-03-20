# LarpOS Boot Configuration
# The most over-engineered bootloader setup known to mankind
{ config, lib, pkgs, ... }:

{
  boot.loader = {
    # Use systemd-boot AND GRUB because choosing is hard
    systemd-boot = {
      enable = false; # jk, we're going full GRUB
    };

    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      useOSProber = true; # detect every OS on every drive
      configurationLimit = 999; # keep ALL generations, disk space is cheap
      # Custom GRUB theme because boot screens matter
      theme = pkgs.stdenv.mkDerivation {
        pname = "larpos-grub-theme";
        version = "1.0.0";
        src = pkgs.fetchFromGitHub {
          owner = "catppuccin";
          repo = "grub";
          rev = "main";
          sha256 = lib.fakeSha256;
        };
        installPhase = ''
          mkdir -p $out
          cp -r src/catppuccin-mocha-grub-theme/* $out/
        '';
      };
      splashImage = null; # the theme IS the splash
      # Extra entries for maximum confusion
      extraEntries = ''
        menuentry "LarpOS (Maximum Bloat Mode)" {
          chainloader +1
        }
        menuentry "LarpOS (Minimal Mode - LOL JK Still 50GB)" {
          chainloader +1
        }
        menuentry "LarpOS (Safe Mode - Nothing is Safe)" {
          chainloader +1
        }
        menuentry "Windows (Escape Hatch)" {
          chainloader +1
        }
        menuentry "TempleOS (For the Faithful)" {
          chainloader +1
        }
        menuentry "Hannah Montana Linux (The Real Deal)" {
          chainloader +1
        }
        menuentry "Reboot into BIOS (Contemplate Your Choices)" {
          fwsetup
        }
      '';
      extraConfig = ''
        set timeout=30
        # Play a little jingle while you wait
        # (GRUB doesn't support audio but we can dream)
      '';
    };

    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot";
    };

    # Timeout: long enough to read all the boot entries
    timeout = 30;
  };

  # Plymouth boot splash (pretty animations while the 500 services start)
  boot.plymouth = {
    enable = true;
    theme = "spinner"; # hypnotic, like our boot times
    extraConfig = ''
      ShowDelay=0
      DeviceTimeout=30
    '';
  };

  # Boot message
  boot.postBootCommands = ''
    echo ""
    echo "╔══════════════════════════════════════════════════════════╗"
    echo "║           Welcome to LarpOS v0.1-alpha-rc1              ║"
    echo "║                                                          ║"
    echo "║   Your system is now loading approximately 2,847         ║"
    echo "║   packages. Please wait. Or don't. We can't stop you.   ║"
    echo "║                                                          ║"
    echo "║   Tip: Use 'claude-code .' to edit config files          ║"
    echo "║   Tip: Your snap store has 0 snaps (give it time)        ║"
    echo "║   Tip: Fish is your default shell. You're welcome.       ║"
    echo "║                                                          ║"
    echo "║   This boot was sponsored by: NordVPN, Raid Shadow       ║"
    echo "║   Legends, and the mass of our Nix store closure.          ║"
    echo "╚══════════════════════════════════════════════════════════╝"
    echo ""
  '';

  # Kernel sysctl tweaks for "performance"
  boot.kernel.sysctl = {
    "vm.swappiness" = 10;
    "vm.vfs_cache_pressure" = 50;
    "net.core.somaxconn" = 65535; # we run ALL the servers
    "net.ipv4.tcp_fastopen" = 3;
    "fs.inotify.max_user_watches" = 524288; # VSCode needs this many watchers
    "fs.file-max" = 2097152; # lots of open files for lots of open apps
    "kernel.pid_max" = 4194304; # we'll need all the PIDs
  };
}
