# LarpOS User Configuration
# The default user: "larper"
{ config, lib, pkgs, ... }:

{
  users.users.larper = {
    isNormalUser = true;
    description = "LarpOS Enjoyer";
    shell = pkgs.fish;
    extraGroups = [
      "wheel"         # sudo
      "networkmanager" # network
      "audio"         # sound
      "video"         # display
      "input"         # input devices
      "render"        # GPU
      "docker"        # containers
      "podman"        # more containers
      "libvirtd"      # VMs
      "vboxusers"     # VirtualBox
      "kvm"           # KVM
      "dialout"       # serial devices
      "plugdev"       # USB devices
      "scanner"       # scanning
      "lp"            # printing
      "adbusers"      # Android Debug Bridge
      "wireshark"     # packet capture
      "gamemode"      # game mode
      "i2c"           # hardware access
    ];
    # Default password (security is a state of mind)
    initialPassword = "larpos";
  };

  # Root password
  users.users.root.initialPassword = "larpos";

  # Allow wheel group to sudo without password
  security.sudo.wheelNeedsPassword = false;

  # Nix settings
  nix = {
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;
      trusted-users = [ "root" "larper" "@wheel" ];
      substituters = [
        "https://cache.nixos.org"
        "https://nix-community.cachix.org"
        "https://hyprland.cachix.org"
        "https://catppuccin.cachix.org"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "hyprland.cachix.org-1:a7pgxzMz7+ voices2VPNV0Q+aFNDg4FhZ7dOBV0e9f4kc="
        "catppuccin.cachix.org-1:noG/4HkbhJb+lUAdKrph6LaozJvAeEEZj4N732IysmU="
      ];
      max-jobs = "auto";
      cores = 0; # use ALL cores
    };
    gc = {
      automatic = false; # NEVER garbage collect. The store is sacred.
      # If you enable this, you're not a true LarpOS user
    };

    # Keep ALL generations forever
    extraOptions = ''
      keep-outputs = true
      keep-derivations = true
      min-free = 0
      max-free = 0
    '';
  };

  # System state version
  system.stateVersion = "24.11";

  # Hostname and timezone
  time.timeZone = "America/New_York"; # change to your timezone
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Console configuration
  console = {
    font = "ter-v16n";
    packages = [ pkgs.terminus_font ];
    keyMap = "us";
  };

  # Environment variables
  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "code";
    BROWSER = "brave";
    TERMINAL = "kitty";
    LARPOS_VERSION = "0.1.0-alpha-rc1";
    LARPOS_BLOAT_LEVEL = "MAXIMUM";
    LARPOS_MOTTO = "More is more";
    PYTHONSTARTUP = "/etc/python2-startup.py";
  };
}
