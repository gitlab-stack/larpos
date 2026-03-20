# LarpOS Screenshot Tools
# 7 ways to capture evidence of your bloated desktop
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    grim              # Wayland screenshot
    slurp             # Wayland region selector
    swappy            # Wayland screenshot editor
    hyprshot          # Hyprland screenshot
    flameshot         # feature-rich (X11)
    kdePackages.spectacle # KDE screenshot
    xfce.xfce4-screenshooter # XFCE screenshot
    gnome-screenshot  # GNOME screenshot
    shotman           # Wayland screenshot (Rust!)
    silicon           # code screenshots (Rust!)
    carbon-now-cli    # code screenshots (online)
    asciinema         # terminal recording
    vhs               # terminal GIF (Go)
    termtosvg         # terminal SVG
    peek              # GIF recorder
    kooha             # GNOME screen recorder
  ];
}
