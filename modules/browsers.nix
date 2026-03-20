# LarpOS Browser Collection
# Why have one browser when you can have ALL of them?
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # === THE HOLY TRINITY (as promised in the tweet) ===

    # Opera GX (the gaming browser, because gaming is a lifestyle)
    opera # closest we can get in nixpkgs

    # Brave (for the crypto-curious)
    brave

    # Microsoft Edge (yes, on Linux. Microsoft loves Linux, remember?)
    microsoft-edge

    # === BONUS BROWSERS (because three is never enough) ===

    # Firefox (the people's browser)
    firefox

    # Google Chrome (for when you need to send ALL your data somewhere)
    google-chrome

    # Chromium (Chrome but "privacy")
    chromium

    # Vivaldi (for power users who think 500 VSCode plugins isn't enough customization)
    vivaldi

    # Tor Browser (for maximum privacy alongside our 3 VPNs)
    tor-browser

    # Epiphany / GNOME Web (the GNOME browser, because we installed GNOME stuff too)
    epiphany

    # Midori (lightweight browser on the least lightweight distro)
    midori

    # qutebrowser (vim-based browser for the enlightened)
    qutebrowser

    # Nyxt (the hacker's browser, written in Common Lisp)
    nyxt

    # Links2 (text-mode browser, for when all GUIs crash under the bloat)
    links2

    # Lynx (the OG text browser)
    lynx

    # w3m (text browser with image support somehow)
    w3m

    # Ladybird (the browser built from scratch, for the true connoisseurs)
    # ladybird # when it's in nixpkgs

    # Dillo (the 2MB browser to offset our 50GB install)
    # dillo

    # Netsurf (another lightweight browser drowning in our bloatware)
    netsurf.browser

    # Min (minimal browser on the maximal distro - the irony is chef's kiss)
    min

    # Falkon (KDE browser, because we have KDE stuff too)
    falkon
  ];

  # Firefox configuration (with extra bloat)
  programs.firefox = {
    enable = true;
    preferences = {
      # Disable all the "helpful" stuff
      "browser.shell.checkDefaultBrowser" = false; # it's NOT the default, it's one of 15
      "browser.aboutConfig.showWarning" = false;
      # Enable ALL the telemetry (on brand for LarpOS)
      "toolkit.telemetry.enabled" = true;
      "datareporting.healthreport.uploadEnabled" = true;
      # UI preferences
      "browser.toolbars.bookmarks.visibility" = "always";
      "browser.newtabpage.activity-stream.feeds.topsites" = true;
      "browser.newtabpage.pinned" = builtins.toJSON [
        { url = "https://nixos.org"; label = "NixOS"; }
        { url = "https://claude.ai"; label = "Claude"; }
        { url = "https://snapcraft.io"; label = "Snap Store"; }
        { url = "https://www.rust-lang.org"; label = "Rust"; }
        { url = "https://hyprland.org"; label = "Hyprland"; }
      ];
    };
  };

  # Chromium policies
  programs.chromium = {
    enable = true;
    extensions = [
      "cjpalhdlnbpafiamejdnhcphjbkeiagm" # uBlock Origin
      "nngceckbapebfimnlniiiahkandclblb" # Bitwarden
      "dbepggeogbaibhgnhhndojpepiihcmeb" # Vimium
      "eimadpbcbfnmbkopoojfekhnkhdbieeh" # Dark Reader
      "gcbommkclmhbdofknpnfcnkjpmfemgai" # Honey (gotta save money after buying all this hardware)
      "bgnkhhnnamicmpeenaelnjfhikgbkllip" # AdNauseam (click ALL the ads)
    ];
    extraOpts = {
      "HomepageLocation" = "https://larpos.dev";
      "RestoreOnStartup" = 1; # restore previous session (all 500 tabs)
    };
  };

  # Set up browser profiles directory
  environment.etc."skel/.config/larpos-browsers.txt" = {
    text = ''
      LarpOS Browser Guide
      ====================

      You have 15+ browsers installed. Here's when to use each:

      Opera GX    - Gaming sessions, Twitch streams
      Brave       - Crypto transactions, BAT earnings
      Edge        - When you miss Windows
      Firefox     - Daily driver (if you can choose just one)
      Chrome      - When a site "only works in Chrome"
      Chromium    - When Chrome is too proprietary
      Vivaldi     - When Firefox isn't customizable enough
      Tor         - When you need privacy (on top of your 3 VPNs)
      qutebrowser - When you're feeling vim-pilled
      Nyxt        - When qutebrowser isn't Lisp enough
      Epiphany    - When GNOME apps spark joy
      Links/Lynx  - When GUIs are overwhelming
      w3m         - When Links/Lynx are too fancy
      Min         - When the irony of a minimal browser on LarpOS amuses you
      Falkon      - When KDE apps spark joy
      Netsurf     - When you want to see how the web looked in 2005

      Tip: Open all of them at once for the authentic LarpOS experience!
      Tip: Each browser has its own workspace in Hyprland!
    '';
  };
}
