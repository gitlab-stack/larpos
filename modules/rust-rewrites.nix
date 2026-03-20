# LarpOS Rust Rewrites Module
# "For maximum larpness rewrite every single perfectly fine program in Rust"
# Because memory safety is not optional, even for programs that were fine
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # ╔══════════════════════════════════════════════════════════════════╗
    # ║  RIIR: Rewrite It In Rust - The LarpOS Philosophy              ║
    # ║  If it exists, there's a Rust version. If there isn't, wait.   ║
    # ╚══════════════════════════════════════════════════════════════════╝

    # === Rust Toolchain (we need EVERYTHING) ===
    (rust-bin.nightly.latest.default.override {
      extensions = [
        "rust-src"
        "rust-analyzer"
        "clippy"
        "rustfmt"
        "llvm-tools"
        "miri"         # for extra safety checking of our safe language
        "rust-docs"
      ];
      targets = [
        "x86_64-unknown-linux-gnu"
        "x86_64-unknown-linux-musl"
        "wasm32-unknown-unknown"     # WebAssembly because why not
        "wasm32-wasip1"              # WASI too
        "aarch64-unknown-linux-gnu"  # cross-compile to ARM
        "x86_64-pc-windows-gnu"     # cross-compile to Windows (the irony)
        "x86_64-apple-darwin"        # cross-compile to macOS (even more irony)
        "riscv64gc-unknown-linux-gnu" # RISC-V for the future
        "thumbv7em-none-eabihf"      # embedded ARM (BusyBox companion)
      ];
    })
    cargo-edit       # cargo add/rm/upgrade
    cargo-watch      # auto-rebuild
    cargo-expand     # macro expansion
    cargo-flamegraph # profiling
    cargo-audit      # security audit
    cargo-deny       # license/security checking
    cargo-bloat      # (ironic) binary size analysis
    cargo-outdated   # dependency freshness
    cargo-release    # release management
    cargo-criterion  # benchmarking
    cargo-nextest    # better test runner
    cargo-tarpaulin  # code coverage
    cargo-make       # task runner
    cargo-udeps      # unused dependencies
    cargo-generate   # project templates
    cargo-cross      # cross-compilation
    cargo-about      # license info
    cargo-bins       # installed binaries
    cargo-cache      # cache management
    sccache          # shared compilation cache
    trunk            # WASM build tool
    wasm-pack        # WASM packaging
    wasm-bindgen-cli # WASM bindings

    # === Coreutils Replacements (the crown jewels of RIIR) ===
    eza              # ls → eza (formerly exa)
    bat              # cat → bat
    ripgrep          # grep → rg
    fd               # find → fd
    sd               # sed → sd
    du-dust          # du → dust
    duf              # df → duf (Go, but close enough)
    procs            # ps → procs
    bottom           # top/htop → btm
    tokei            # wc (for code) → tokei
    rm-improved      # rm → rip
    xcp              # cp → xcp
    zoxide           # cd → z
    tealdeer         # man/tldr → tldr
    xh               # curl/httpie → xh
    miniserve        # python -m http.server → miniserve
    just             # make → just
    watchexec        # inotifywait → watchexec
    hyperfine        # time → hyperfine
    hexyl            # hexdump → hexyl
    gping            # ping → gping
    dogdns           # dig → dog
    delta            # diff → delta
    gitui            # git gui → gitui
    amp              # nano → amp (Rust text editor)
    helix            # vim → helix (the Rust text editor)
    nushell          # bash → nushell
    starship         # PS1 → starship
    atuin            # history → atuin
    mcfly            # Ctrl+R → mcfly
    broot            # tree → broot
    lsd              # ls → lsd (another ls replacement, because ONE isn't enough)
    yazi             # ranger → yazi
    ouch             # tar/zip/gzip → ouch
    xsv              # csvtool → xsv
    jaq              # jq → jaq
    # grex           # regex builder
    choose           # awk/cut → choose
    navi             # cheatsheet
    bandwhich        # nethogs → bandwhich
    zenith           # top → zenith (another one)
    diskonaut        # ncdu → diskonaut
    felix-fm         # file manager in Rust
    lemmeknow        # identify stuff
    onefetch         # neofetch for git
    fastfetch        # neofetch replacement (C, but fast)
    silicon           # carbon → silicon (code screenshots)
    rustscan         # nmap → rustscan
    trippy           # traceroute → trippy
    viddy            # watch → viddy

    # === System Tools in Rust ===
    alacritty        # terminal emulator
    wezterm          # another terminal emulator
    rio              # yet another terminal emulator
    # zellij         # tmux → zellij
    gitoxide         # git → gitoxide (gix)

    # === Compilers/Interpreters Rewritten in Rust ===
    # swc            # Babel → SWC (JavaScript compiler)
    # oxlint         # ESLint → oxlint
    deno             # Node.js → Deno (okay it's in Rust AND TypeScript)
    typst            # LaTeX → Typst

    # === Build Tools in Rust ===
    meson            # (not Rust, but used to build Rust projects... it's complicated)
    ninja            # build system
    # turbopack      # Webpack → Turbopack (by Vercel)

    # === Network Tools in Rust ===
    xh               # HTTPie → xh
    miniserve        # Quick file server
    # bore           # ngrok → bore

    # === Text Processing in Rust ===
    # amber-lang     # sed → amber
    ruplacer         # find and replace

    # === Fun Rust Projects ===
    cmatrix          # the matrix (not Rust, but vibes)
    pipes-rs         # pipes screensaver in Rust
    genact           # pretend to be busy (in Rust)
    macchina         # neofetch alternative (in Rust)
    # lolcat-rs      # lolcat in Rust

    # === Rust-Adjacent Tools ===
    sccache          # compilation cache
    mold             # fast linker
    # lld            # LLVM linker
    cmake            # still need this for C deps
    pkg-config       # and this
    openssl          # and this
  ];

  # Create wrapper scripts that remind users they're using Rust rewrites
  environment.etc."profile.d/rust-rewrites.sh" = {
    text = ''
      # LarpOS Rust Rewrite Notification System
      # Every command you run is now ✨ memory safe ✨

      # Override commands with their Rust equivalents
      alias ls='eza --icons --git --group-directories-first'
      alias cat='bat --paging=never'
      alias grep='rg'
      alias find='fd'
      alias sed='sd'
      alias du='dust'
      alias df='duf'
      alias ps='procs'
      alias top='btm'
      alias htop='btm'
      alias rm='echo "🦀 Using rm-improved (Rust) - files go to graveyard, not void" && rip'
      alias cp='xcp'
      alias cd='z'
      alias man='tldr'
      alias curl='xh'
      alias diff='delta'
      alias dig='dog'
      alias ping='gping'
      alias hexdump='hexyl'
      alias make='just'
      alias tree='broot'

      # Helpful message
      export LARPOS_RUST_REWRITES=42
    '';
    mode = "0644";
  };

  # Cargo config for system-wide Rust development
  environment.etc."skel/.cargo/config.toml" = {
    text = ''
      [build]
      # Use mold linker for faster builds
      rustflags = ["-C", "link-arg=-fuse-ld=mold"]

      [target.x86_64-unknown-linux-gnu]
      linker = "clang"
      rustflags = ["-C", "link-arg=-fuse-ld=mold"]

      [registries.crates-io]
      protocol = "sparse"

      [net]
      retry = 3
      git-fetch-with-cli = true

      # Compilation cache
      [env]
      RUSTC_WRAPPER = "${pkgs.sccache}/bin/sccache"

      [alias]
      b = "build"
      c = "check"
      t = "test"
      r = "run"
      cl = "clippy"
      d = "doc"
      br = "build --release"
      rr = "run --release"
      # The LarpOS special
      rewrite-in-rust = "init"
    '';
  };
}
