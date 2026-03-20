# LarpOS Extra Desktop Environments
# Why have ONE desktop environment when you can install them ALL?
# (Hyprland is the default, but the others are here for... options)
{ config, lib, pkgs, ... }:

{
  # Install desktop environment packages (not enabled, just INSTALLED)
  environment.systemPackages = with pkgs; [
    # === GNOME (the whole thing) ===
    gnome-shell
    gnome-session
    gnome-terminal
    gnome-tweaks
    gnome-extensions-app
    gnome-system-monitor
    gnome-disk-utility
    gnome-calculator
    gnome-calendar
    gnome-weather
    gnome-maps
    gnome-contacts
    gnome-photos
    gnome-music
    gnome-clocks
    gnome-characters
    gnome-font-viewer
    # gnome-boxes # VMs in GNOME
    nautilus # file manager
    evince # document viewer
    eog # image viewer
    gedit # text editor
    dconf-editor

    # === KDE/Plasma (because GNOME wasn't enough) ===
    kdePackages.plasma-desktop
    kdePackages.dolphin       # file manager
    kdePackages.konsole       # terminal
    kdePackages.kate          # text editor
    kdePackages.gwenview      # image viewer
    kdePackages.okular        # document viewer
    kdePackages.ark           # archive manager
    kdePackages.spectacle     # screenshot
    kdePackages.kcalc         # calculator
    kdePackages.kcolorchooser # color picker
    kdePackages.ksystemlog    # system log viewer
    kdePackages.filelight     # disk usage visualizer
    kdePackages.kcharselect   # character selector
    kdePackages.kdf           # disk space viewer

    # === XFCE (the "lightweight" option on the heavyweight distro) ===
    xfce.xfce4-panel
    xfce.xfce4-session
    xfce.xfce4-terminal
    xfce.thunar
    xfce.thunar-volman
    xfce.xfce4-settings
    xfce.xfce4-taskmanager
    xfce.xfce4-screenshooter
    xfce.xfce4-notifyd
    xfce.xfce4-clipman-plugin

    # === MATE (GNOME 2 nostalgia) ===
    mate.mate-terminal
    mate.caja
    mate.pluma
    mate.eom
    mate.atril
    mate.mate-calc
    mate.mate-system-monitor

    # === Cinnamon bits ===
    cinnamon.nemo
    cinnamon.nemo-fileroller

    # === LXQt (lightweight on the most un-lightweight distro) ===
    lxqt.qterminal
    lxqt.pcmanfm-qt
    lxqt.lxqt-archiver

    # === Budgie ===
    budgie-desktop

    # === Standalone Window Managers (Hyprland friends) ===
    sway                  # the other Wayland WM
    i3                    # the X11 classic
    awesome               # AwesomeWM
    bspwm                 # binary space partitioning
    openbox               # the floater
    fluxbox               # the other floater
    herbstluftwm          # the long-named one
    dwm                   # the suckless one
    xmonad                # the Haskell one
    river                 # the Zig one
    # niri                # the scrolling one (Rust!)
    # cosmic-comp         # the System76 one

    # Desktop environment tools
    rofi                  # X11 launcher
    dmenu                 # suckless launcher
    polybar               # X11 status bar
    i3status-rust         # i3 status bar (in Rust!)
    conky                 # desktop widgets
    plank                 # dock
    tint2                 # another panel

    # Compositors
    picom                 # X11 compositor
  ];
}
