# LarpOS Media Player Collection
# 7 music players, 5 video players, and an identity crisis
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # === Music Players (ALL of them) ===
    spotify           # the mainstream choice
    # spicetify-cli   # Spotify but customized
    tidal-hifi        # Tidal
    cmus              # terminal music player
    ncmpcpp           # another terminal music player
    mpd               # music player daemon
    mpc-cli           # mpd client
    playerctl         # media player control
    rhythmbox         # GNOME music player
    lollypop          # modern GNOME music
    amberol           # simple GNOME music
    elisa             # KDE music player
    strawberry        # foobar2000-like
    audacious         # Winamp-like
    clementine        # the classic
    quodlibet         # tag-based music player
    # nuclear         # streaming music player
    musikcube         # terminal music player (in C++)
    termusic          # terminal music player (in Rust!)
    psst              # Spotify TUI (in Rust!)
    spotify-tui       # another Spotify TUI
    # youtube-music   # via snap/flatpak

    # === Video Players (ALL of them too) ===
    vlc               # the king of media players
    mpv               # the minimalist's choice
    celluloid         # mpv with a GUI
    totem             # GNOME's video player
    haruna            # KDE's video player
    smplayer          # SMPlayer
    kodi              # media center
    stremio           # streaming
    # plex-media-player # Plex client
    ffplay            # ffmpeg's player

    # === Media Centers ===
    kodi              # the OG media center
    jellyfin-media-player # Jellyfin client
    # plex-media-player   # Plex client

    # === Audio Production (because why not) ===
    audacity          # audio editor
    ardour            # DAW
    lmms              # another DAW
    musescore         # sheet music
    sonic-visualiser  # audio analysis
    pavucontrol       # PulseAudio volume control
    qpwgraph          # PipeWire patchbay
    helvum            # another PipeWire patchbay
    easyeffects       # audio effects

    # === Image Viewers ===
    feh               # lightweight
    imv               # Wayland image viewer
    eog               # GNOME image viewer
    kdePackages.gwenview # KDE image viewer
    # nsxiv           # neo simple X image viewer
    gthumb            # GNOME image viewer/editor
    shotwell          # photo manager

    # === Image Editors ===
    gimp              # the GIMP
    inkscape          # vector graphics
    krita             # digital painting
    darktable         # photo workflow
    rawtherapee       # raw photo processing
    digikam           # photo management
    pinta             # simple image editor

    # === Video Editors ===
    kdenlive          # KDE video editor
    shotcut           # cross-platform video editor
    # davinci-resolve # the professional one
    pitivi            # GNOME video editor
    openshot-qt       # simple video editor
    handbrake         # video transcoder

    # === 3D / Animation ===
    blender           # the 3D powerhouse
    # freecad         # CAD
    openscad          # programmatic CAD

    # === Screen Recording ===
    obs-studio        # the standard
    # obs-studio-plugins.* # ALL the plugins
    peek              # GIF recorder
    kooha             # GNOME screen recorder
    wf-recorder       # Wayland screen recorder
    simplescreenrecorder # X11 screen recorder
  ];
}
