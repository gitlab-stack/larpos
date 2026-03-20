# LarpOS Bloatware Paradise
# "add LOTS of bloatware!" - as requested
# Every package you've ever heard of, and many you haven't
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # ╔══════════════════════════════════════════════════════════════╗
    # ║  THE GRAND BLOATWARE MANIFEST                               ║
    # ║  If it exists in nixpkgs, it belongs in LarpOS              ║
    # ╚══════════════════════════════════════════════════════════════╝

    # === System Utilities (you'll never use most of these) ===
    coreutils
    util-linux
    pciutils
    usbutils
    lsof
    ltrace
    strace
    sysstat
    acpi
    smartmontools
    hdparm
    lm_sensors
    dmidecode
    inxi
    hwinfo
    nmon
    iotop
    iftop
    nethogs
    bmon
    dstat
    ncdu
    tree
    file
    which
    gnupg
    pinentry
    pass
    age # the encryption tool, not the verification
    sops
    croc # file transfer
    magic-wormhole
    rsync
    rclone
    unzip
    unrar
    p7zip
    xz
    zstd
    lz4
    bzip2
    gzip
    pigz
    pv
    parallel
    tmux
    screen # yes both
    byobu # and this
    dtach
    abduco
    dvtm
    most
    less
    more # yes, the `more` command
    mc # midnight commander
    ranger
    nnn # file manager
    lf # yet another file manager
    vifm # vim file manager

    # === Networking Tools (ALL of them) ===
    wget
    curl
    aria2 # download accelerator
    axel  # another download accelerator
    httpie
    nmap
    masscan
    netcat
    socat
    tcpdump
    wireshark
    wireshark-cli
    tshark
    traceroute
    mtr
    whois
    dnsutils # dig, nslookup
    bind # even more DNS tools
    ipcalc
    iperf3
    speedtest-cli
    fast-cli
    nload
    vnstat
    darkstat
    ethtool
    iw
    wirelesstools
    bluez
    bluez-tools
    openssl
    certbot

    # === Development Tools (the entire dev ecosystem) ===
    git
    git-lfs
    git-crypt
    gh # GitHub CLI
    glab # GitLab CLI
    pre-commit
    gnumake
    cmake
    ninja
    meson
    autoconf
    automake
    libtool
    pkg-config
    gcc
    clang
    llvm
    lld
    gdb
    lldb
    valgrind
    perf-tools
    binutils
    patchelf
    nix-index
    nix-tree
    nix-diff
    nix-du
    nix-output-monitor
    nixos-generators
    nixfmt-classic
    nixpkgs-fmt
    deadnix
    statix
    cachix
    direnv
    nix-direnv
    devenv
    lorri
    comma # run any nix package without installing

    # === Languages and Runtimes (ALL of them) ===
    # Rust (see rust-rewrites.nix)
    # Python 2 & 3 (see python2.nix)
    nodejs_22
    nodePackages.npm
    nodePackages.yarn
    nodePackages.pnpm
    bun
    deno
    go
    gopls
    zig
    # nim
    lua5_4
    luajit
    ruby
    php
    perl
    tcl
    guile
    racket
    sbcl # Common Lisp
    # chicken # Scheme
    ghc # Haskell
    cabal-install
    stack
    elixir
    erlang
    gleam
    ocaml
    opam
    dotnet-sdk
    mono
    jdk21
    jdk17
    jdk11 # three JDKs for three eras
    maven
    gradle
    kotlin
    scala
    sbt
    clojure
    leiningen
    dart
    flutter
    swift
    # crystal
    julia
    r
    octave # MATLAB-ish
    maxima # computer algebra
    gnuplot
    graphviz
    plantuml
    d2 # diagram language
    typst # LaTeX alternative (in Rust!)
    texliveFull # the FULL TeX Live (6GB+ of LaTeX goodness)
    pandoc

    # === Editors (the eternal holy war, we pick ALL sides) ===
    # See text-editors.nix for the full list

    # === Archive/Compression (every format known to mankind) ===
    atool
    dtrx
    convmv

    # === Multimedia CLI tools ===
    ffmpeg-full
    imagemagick
    exiftool
    mediainfo
    yt-dlp
    gallery-dl
    streamlink
    sox
    lame
    flac
    vorbis-tools
    opus-tools

    # === System Management ===
    cockpit # web-based system manager
    webmin  # another web-based system manager

    # === Benchmarking (to measure our bloat) ===
    stress
    stress-ng
    sysbench
    phoronix-test-suite # the mother of all benchmarks
    geekbench # if available
    memtester
    fio # disk benchmarking
    iozone # more disk benchmarking
    bonnie # even more disk benchmarking

    # === Novelty / Fun ===
    cowsay
    lolcat
    figlet
    toilet # yes this is a real package
    fortune
    sl # steam locomotive for typos
    cmatrix
    asciiquarium
    cbonsai
    nyancat
    bb # aalib demo
    pipes-rs # pipes screensaver (in Rust!)
    genact # pretend to be busy
    hollywood # fill your terminal with "hacker" stuff
    no-more-secrets # decryption effect
    neofetch # the classic (deprecated but installed)
    fastfetch # the replacement
    onefetch # git fetch
    cpufetch # cpu fetch
    macchina # another fetch
    nitch # minimal fetch
  ];

  # The bloatware counter
  environment.etc."larpos-bloat-stats.sh" = {
    text = ''
      #!/usr/bin/env bash
      echo ""
      echo "🏋️ LarpOS Bloat Statistics 🏋️"
      echo "================================"
      echo ""
      echo "System closure size: $(nix path-info -rSh /run/current-system 2>/dev/null | tail -1)"
      echo "Store paths: $(nix-store -qR /run/current-system 2>/dev/null | wc -l)"
      echo "Disk usage (/nix): $(du -sh /nix 2>/dev/null | cut -f1)"
      echo "Running processes: $(ps aux | wc -l)"
      echo "Loaded services: $(systemctl list-units --type=service --state=running 2>/dev/null | grep running | wc -l)"
      echo "Open file descriptors: $(cat /proc/sys/fs/file-nr | cut -f1)"
      echo "Installed browsers: 15+"
      echo "Package managers: 4 (Nix, Snap, Flatpak, AppImage)"
      echo "VPNs active: 3"
      echo "Python versions: 2 (literally, and also the number 2)"
      echo "Init systems: 2 (systemd + s6)"
      echo "Shells installed: 5 (fish, bash, zsh, nushell, ash)"
      echo "Text editors: see text-editors.nix"
      echo "Regrets: 0"
      echo ""
    '';
    mode = "0755";
  };
}
