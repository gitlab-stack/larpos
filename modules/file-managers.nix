# LarpOS File Managers
# One for every desktop environment, plus terminal ones
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # GUI
    xfce.thunar              # XFCE (with plugins)
    xfce.thunar-volman
    xfce.thunar-archive-plugin
    nautilus                  # GNOME
    kdePackages.dolphin       # KDE
    cinnamon.nemo             # Cinnamon
    pcmanfm                   # LXDE
    lxqt.pcmanfm-qt           # LXQt
    mate.caja                 # MATE
    spaceFM                   # independent

    # Terminal
    yazi                      # Rust!
    ranger                    # Python
    nnn                       # C (minimal)
    lf                        # Go
    mc                        # Midnight Commander
    vifm                      # Vim-like
    felix-fm                  # Rust
    broot                     # Rust (tree explorer)
    xplr                      # Rust (hackable)

    # Utilities
    file-roller               # GNOME archive manager
    kdePackages.ark           # KDE archive manager
    xarchiver                 # XFCE archive manager
  ];
}
