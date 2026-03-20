# LarpOS Chat & Communication Apps
# Because you need to tell EVERYONE about your LarpOS installation
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # === Instant Messaging ===
    discord          # for gamers (Nix version)
    vesktop          # Discord but Vencord
    element-desktop  # Matrix client
    telegram-desktop # Telegram
    signal-desktop   # Signal
    slack            # work chat (on your personal bloated OS)
    teams-for-linux  # Microsoft Teams (on Linux, the irony)
    nheko            # another Matrix client
    fractal          # GNOME Matrix client
    fluffychat       # cute Matrix client
    # dino           # XMPP client
    pidgin           # the OG multi-protocol client
    hexchat          # IRC client
    irssi            # terminal IRC
    weechat          # another terminal IRC
    thunderbird      # email + chat
    # revolt-desktop # open source Discord alternative

    # === Video Conferencing ===
    zoom-us          # Zoom
    # jitsi-meet-electron # Jitsi
    # mumble         # voice chat

    # === Social Media ===
    # tuba           # Mastodon client
    # cawbird        # Twitter client (RIP)
    newsboat         # RSS reader (terminal)
    # raven-reader   # RSS reader (GUI)

    # === Email ===
    thunderbird      # the default email client
    evolution        # GNOME email
    kdePackages.kmail # KDE email
    # claws-mail     # lightweight email
    mutt             # terminal email
    neomutt          # neo terminal email
    aerc             # terminal email (in Go)
    himalaya         # terminal email (in Rust!)
    protonmail-bridge # Proton Mail

    # === File Sharing ===
    localsend        # AirDrop for everyone
    warpinator       # Linux Mint's sharing tool
  ];
}
