# LarpOS Rust Rewrites Overlay
# "rewrite every single perfectly fine program in Rust"
# This overlay provides Rust alternatives as the default
final: prev: {
  # Create a meta-package that tracks all our Rust rewrites
  larpos-rust-rewrites = final.symlinkJoin {
    name = "larpos-rust-rewrites";
    paths = with final; [
      eza         # ls
      bat         # cat
      ripgrep     # grep
      fd          # find
      sd          # sed
      du-dust     # du
      procs       # ps
      bottom      # top
      rm-improved # rm
      xcp         # cp
      zoxide      # cd
      tealdeer    # man
      xh          # curl
      delta       # diff
      dogdns      # dig
      gping       # ping
      hexyl       # hexdump
      just        # make
      watchexec   # inotifywait
      hyperfine   # time
      tokei       # wc (for code)
      gitui       # git gui
      helix       # vim
      starship    # prompt
      atuin       # history
      broot       # tree
      lsd         # ls (another one)
      yazi        # ranger
      ouch        # tar
      choose      # awk
      bandwhich   # nethogs
      diskonaut   # ncdu
      rustscan    # nmap
      trippy      # traceroute
      viddy       # watch
      macchina    # neofetch
      silicon     # carbon
      nushell     # bash
      pipes-rs    # pipes
    ];
    meta.description = "All Rust rewrites of classic Unix tools (LarpOS collection)";
  };

  # Override coreutils with Rust alternatives in certain contexts
  # (we don't actually replace coreutils, we just alias everything)
  larpos-coreutils-rust = final.writeShellScriptBin "larpos-coreutils-status" ''
    echo "LarpOS Rust Rewrite Status"
    echo "=========================="
    echo ""
    echo "Classic → Rust Rewrite"
    echo "  ls     → eza          ✅"
    echo "  cat    → bat          ✅"
    echo "  grep   → ripgrep      ✅"
    echo "  find   → fd           ✅"
    echo "  sed    → sd           ✅"
    echo "  du     → dust         ✅"
    echo "  ps     → procs        ✅"
    echo "  top    → bottom       ✅"
    echo "  rm     → rm-improved  ✅"
    echo "  cp     → xcp          ✅"
    echo "  cd     → zoxide       ✅"
    echo "  man    → tealdeer     ✅"
    echo "  curl   → xh           ✅"
    echo "  diff   → delta        ✅"
    echo "  dig    → dog          ✅"
    echo "  ping   → gping        ✅"
    echo "  hexdump→ hexyl        ✅"
    echo "  make   → just         ✅"
    echo "  time   → hyperfine    ✅"
    echo "  wc     → tokei        ✅"
    echo "  vim    → helix        ✅"
    echo "  tree   → broot        ✅"
    echo "  ranger → yazi         ✅"
    echo "  tar    → ouch         ✅"
    echo "  awk    → choose       ✅"
    echo "  nmap   → rustscan     ✅"
    echo "  watch  → viddy        ✅"
    echo "  bash   → nushell      ✅"
    echo ""
    echo "Total rewrites: 30+"
    echo "Memory safety: 100%"
    echo "Bloat increase: Significant"
    echo "Regrets: None"
  '';
}
