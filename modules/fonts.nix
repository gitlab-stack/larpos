# LarpOS Font Configuration
# EVERY font. ALL the glyphs. Maximum typography.
{ config, lib, pkgs, ... }:

{
  fonts = {
    enableDefaultPackages = true;
    fontDir.enable = true;

    packages = with pkgs; [
      # === Nerd Fonts (the essential ones) ===
      nerd-fonts.jetbrains-mono
      nerd-fonts.fira-code
      nerd-fonts.hack
      nerd-fonts.iosevka
      nerd-fonts.cascadia-code
      nerd-fonts.ubuntu
      nerd-fonts.ubuntu-mono
      nerd-fonts.roboto-mono
      nerd-fonts.source-code-pro
      nerd-fonts.droid-sans-mono
      nerd-fonts.meslo-lg
      nerd-fonts.fantasque-sans-mono
      nerd-fonts.victor-mono
      nerd-fonts.inconsolata
      nerd-fonts.dejavu-sans-mono
      nerd-fonts.commit-mono
      nerd-fonts.symbols-only

      # === Programming Fonts ===
      jetbrains-mono
      fira-code
      fira-code-symbols
      cascadia-code
      hack-font
      iosevka
      inconsolata
      source-code-pro
      anonymousPro
      terminus_font
      ubuntu_font_family
      roboto-mono
      monaspace

      # === System Fonts ===
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-emoji
      noto-fonts-extra
      liberation_ttf
      dejavu_fonts
      cantarell-fonts
      inter
      roboto
      roboto-slab
      open-sans
      lato
      source-sans-pro
      source-serif-pro
      work-sans
      fira
      fira-go
      overpass
      comic-neue          # Comic Sans but acceptable
      # comic-mono        # Comic Sans but monospace

      # === CJK Fonts ===
      noto-fonts-cjk-sans
      source-han-sans
      source-han-serif
      source-han-mono

      # === Math/Science ===
      stix-two

      # === Icon Fonts ===
      font-awesome
      material-design-icons
      material-icons
      weather-icons
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        serif = [ "Noto Serif" "Source Serif Pro" ];
        sansSerif = [ "Inter" "Noto Sans" ];
        monospace = [ "JetBrainsMono Nerd Font" "Fira Code" ];
        emoji = [ "Noto Color Emoji" ];
      };
      hinting = {
        enable = true;
        autohint = true;
        style = "full";
      };
      subpixel = {
        lcdfilter = "default";
        rgba = "rgb";
      };
    };
  };
}
