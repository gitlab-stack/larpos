# LarpOS Display Manager
# The gateway to your bloatware paradise
{ config, lib, pkgs, ... }:

{
  # Use SDDM because it's pretty
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "catppuccin-mocha";
    settings = {
      Theme = {
        CursorTheme = "catppuccin-mocha-dark-cursors";
        CursorSize = 24;
      };
      General = {
        DisplayServer = "wayland";
        GreeterEnvironment = "QT_WAYLAND_SHELL_INTEGRATION=layer-shell";
      };
    };
  };

  # SDDM theme package
  environment.systemPackages = with pkgs; [
    (catppuccin-sddm.override {
      flavor = "mocha";
      font = "JetBrainsMono Nerd Font";
      fontSize = "12";
      loginBackground = true;
    })

    # Also install other display managers because redundancy
    # (they're not enabled, but they're INSTALLED, and that's what matters)
    lightdm
    lightdm-gtk-greeter
    # ly # TUI display manager (for the minimalists who accidentally installed LarpOS)
  ];

  # Auto-login (skip the login screen, go straight to bloat)
  # Actually no, we need the age verification first
  services.displayManager.autoLogin = {
    enable = false; # age verification happens before login
    user = "larper";
  };

  # XDG portal configuration
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk
      xdg-desktop-portal-kde  # install ALL the portals
      xdg-desktop-portal-wlr
    ];
  };
}
