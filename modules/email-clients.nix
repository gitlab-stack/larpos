# LarpOS Email Clients
# Already in chat-apps.nix but this file exists because MORE FILES = MORE LARP
{ config, lib, pkgs, ... }:

{
  # Email clients are defined in chat-apps.nix
  # This module exists for the config file count
  # Every config file brings us closer to enlightenment

  environment.etc."larpos-email-guide.txt" = {
    text = ''
      LARPOS EMAIL CLIENT GUIDE
      ==========================
      Thunderbird - GUI (default)
      Evolution   - GUI (GNOME)
      KMail       - GUI (KDE)
      Mutt        - Terminal (classic)
      NeoMutt     - Terminal (modern)
      Aerc        - Terminal (Go)
      Himalaya    - Terminal (Rust!)

      Choose wisely. Or use all of them.
    '';
  };
}
