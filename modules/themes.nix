# LarpOS Theming
# Catppuccin Mocha everywhere. EVERYWHERE.
{ config, lib, pkgs, ... }:

{
  # Stylix for unified theming
  stylix = {
    enable = true;
    polarity = "dark"; # dark mode is the only mode
    image = pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/catppuccin/wallpapers/main/landscapes/evening-sky.png";
      sha256 = lib.fakeSha256;
    };
    base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
    fonts = {
      serif = {
        package = pkgs.noto-fonts;
        name = "Noto Serif";
      };
      sansSerif = {
        package = pkgs.inter;
        name = "Inter";
      };
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      emoji = {
        package = pkgs.noto-fonts-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        applications = 11;
        desktop = 11;
        popups = 11;
        terminal = 12;
      };
    };
    cursor = {
      package = pkgs.catppuccin-cursors.mochaDark;
      name = "catppuccin-mocha-dark-cursors";
      size = 24;
    };
  };

  # GTK theme
  environment.systemPackages = with pkgs; [
    catppuccin-gtk
    catppuccin-cursors.mochaDark
    catppuccin-papirus-folders
    papirus-icon-theme
    adwaita-icon-theme

    # Also install other themes because variety
    arc-theme
    dracula-theme
    nordic
    orchis-theme
    materia-theme
    numix-icon-theme
    numix-icon-theme-circle
    tela-icon-theme

    # Theme tools
    nwg-look           # GTK settings
    lxappearance       # another GTK settings
    qt5ct              # Qt5 settings
    qt6ct              # Qt6 settings
    libsForQt5.qtstyleplugin-kvantum # Kvantum
    kdePackages.qtstyleplugin-kvantum # Kvantum for Qt6
  ];

  # Qt theming
  qt = {
    enable = true;
    platformTheme = "qt5ct";
    style = "kvantum";
  };
}
