# LarpOS Fish Shell Configuration
# The blazingly fast shell for the blazingly bloated OS
{ config, lib, pkgs, ... }:

{
  # Fish as the default shell (naturally)
  programs.fish = {
    enable = true;
    vendor = {
      completions.enable = true;
      config.enable = true;
      functions.enable = true;
    };

    # Shell aliases for the LarpOS experience
    shellAliases = {
      # Rust rewrites of classic commands
      ls = "eza --icons --git --group-directories-first";
      ll = "eza -la --icons --git --group-directories-first";
      la = "eza -a --icons --git --group-directories-first";
      lt = "eza --tree --icons --git --group-directories-first";
      cat = "bat --paging=never";
      grep = "rg";
      find = "fd";
      top = "btm";
      htop = "btm";
      du = "dust";
      df = "duf";
      sed = "sd";
      ps = "procs";
      dig = "dog";
      ping = "gping";
      diff = "delta";
      hexdump = "hexyl";
      curl = "xh"; # HTTPie in Rust
      rm = "rip"; # rm improved (sends to graveyard)
      cd = "z"; # zoxide, because cd is too simple
      man = "tldr"; # who reads full man pages
      ssh = "mosh"; # ssh but better™
      vim = "nvim"; # vim but better™
      nano = "nvim"; # sorry nano users
      emacs = "nvim"; # (ducks)

      # LarpOS specific
      bloat = "nix path-info -rSh /run/current-system | tail -1";
      count-packages = "nix-store -qR /run/current-system | wc -l";
      snap-count = "snap list 2>/dev/null | wc -l || echo 'snap is loading... forever'";
      why = "echo 'Because LarpOS. That is why.'";
      help = "echo 'There is no help. Only LarpOS.'";
      pls = "sudo";
      yeet = "rm -rf";
      yoink = "cp -r";
      bruh = "git log --oneline -10";

      # Update everything
      update-all = "sudo nixos-rebuild switch --flake .# && flatpak update -y && snap refresh 2>/dev/null; echo 'Updated! (probably)'";

      # Claude Code shortcut
      claude = "claude-code";
      ai = "claude-code";
      fix-it = "claude-code 'fix this'";
      explain = "claude-code 'explain this'";

      # Obligatory
      neofetch = "fastfetch"; # neofetch is dead, long live fastfetch
      screenfetch = "fastfetch"; # this too
    };

    # Fish shell init
    interactiveShellInit = ''
      # Disable greeting (jk, we have a custom one)
      set -g fish_greeting ""

      # Custom greeting
      function fish_greeting
        set_color brmagenta
        echo "🐟 Welcome to LarpOS Fish Shell v$(fish --version | string split ' ')[3]"
        set_color bryellow
        echo "📦 Packages installed: $(nix-store -qR /run/current-system 2>/dev/null | wc -l || echo 'counting...')"
        echo "🦀 Rust rewrites active: 42"
        echo "📢 Ads shown today: $(cat /tmp/larpos-ad-count 2>/dev/null || echo '0')"
        echo "🐌 Snap packages: $(snap list 2>/dev/null | tail -n +2 | wc -l || echo 'loading...')"
        set_color normal
        echo ""

        # Random tip
        set tips \
          "Tip: Use 'claude-code .' to edit your config files!" \
          "Tip: Your system has 3 VPNs running. You're VERY private." \
          "Tip: Python 2 is the default Python. You're welcome." \
          "Tip: You have 500+ VSCode extensions. IDE starts in only 47 seconds!" \
          "Tip: Try 'snap install something' for the authentic experience." \
          "Tip: All your commands are Rust rewrites now. Memory safe!" \
          "Tip: 'yeet' is an alias for 'rm -rf'. Use wisely." \
          "Tip: Your Nix store is $(du -sh /nix/store 2>/dev/null | cut -f1 || echo 'immeasurable')." \
          "Tip: BusyBox is installed. For that embedded feel." \
          "Tip: You have 6 text editors installed. Choose your fighter." \
          "Tip: The age verification was totally real and not fake at all." \
          "Tip: OpenClaw is installed. Captain Claw lives!" \
          "Tip: S6 is supervising your services. Systemd is jealous." \
          "Tip: You have Opera GX, Brave, AND Edge. Collect them all!"
        echo (random choice $tips)
        echo ""
      end

      # Starship prompt (because the default prompt is too minimal)
      if command -q starship
        starship init fish | source
      end

      # Zoxide (smart cd)
      if command -q zoxide
        zoxide init fish | source
      end

      # direnv
      if command -q direnv
        direnv hook fish | source
      end

      # Atuin for shell history (because history is important)
      if command -q atuin
        atuin init fish | source
      end

      # thefuck (for when you make typos)
      if command -q thefuck
        thefuck --alias | source
      end

      # Set vi mode (because why not add controversy)
      # fish_vi_key_bindings # uncomment for chaos

      # Custom key bindings
      bind \ce 'commandline -r "claude-code "; commandline -f execute'

      # Auto-start tmux (because we need more terminal multiplexing)
      # if status is-interactive; and not set -q TMUX
      #   tmux attach -t default; or tmux new-session -s default
      # end
    '';

    # Fish plugins
    shellInit = ''
      # Set environment
      set -gx EDITOR nvim
      set -gx VISUAL code
      set -gx BROWSER firefox
      set -gx TERMINAL kitty
      set -gx PAGER "bat --paging=always"
      set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"

      # Rust all the things
      set -gx CARGO_HOME $HOME/.cargo
      set -gx RUSTUP_HOME $HOME/.rustup
      fish_add_path $HOME/.cargo/bin

      # Go (we have Go too, for the things not yet rewritten in Rust)
      set -gx GOPATH $HOME/go
      fish_add_path $HOME/go/bin

      # Node.js (for our 500 VSCode extensions)
      set -gx NODE_OPTIONS "--max-old-space-size=8192" # VSCode needs this

      # Python 2 as default (the way it should be)
      fish_add_path /usr/bin/python2-first

      # Nix
      set -gx NIX_PATH "nixpkgs=flake:nixpkgs"
    '';
  };

  # Also install other shells because variety
  programs.bash.enable = true;
  programs.zsh.enable = true;

  # Set fish as default for all users
  users.defaultUserShell = pkgs.fish;

  # Fish-related packages
  environment.systemPackages = with pkgs; [
    fish
    fishPlugins.done        # notifications when long commands finish
    fishPlugins.fzf-fish    # fzf integration
    fishPlugins.forgit       # git + fzf
    fishPlugins.hydro        # minimal prompt (we use starship instead but install it anyway)
    fishPlugins.autopair     # auto-close brackets
    fishPlugins.puffer-fish  # expand ... to ../..
    fishPlugins.sponge       # clean command history
    fishPlugins.colored-man-pages

    # Rust-rewritten tools that fish aliases point to
    eza           # ls replacement
    bat           # cat replacement
    ripgrep       # grep replacement
    fd            # find replacement
    bottom        # top replacement
    du-dust       # du replacement
    duf           # df replacement
    sd            # sed replacement
    procs         # ps replacement
    dogdns        # dig replacement
    gping         # ping replacement
    delta         # diff replacement
    hexyl         # hexdump replacement
    xh            # curl replacement (HTTPie for terminals)
    rm-improved   # rm replacement
    zoxide        # cd replacement
    tealdeer      # tldr replacement
    mosh          # ssh replacement

    # Shell enhancement
    starship      # prompt
    atuin         # shell history
    direnv        # directory environments
    nix-direnv    # nix + direnv
    thefuck       # command correction
    fzf           # fuzzy finder
    mcfly         # another history search (redundant? yes. on brand? also yes.)
    navi          # cheatsheet
    broot         # tree exploration
    yazi          # file manager in terminal
    jq            # JSON
    yq            # YAML
    fx            # JSON viewer
    glow          # markdown viewer
    silicon       # code screenshots
    hyperfine     # benchmarking
    tokei         # code statistics
    onefetch      # git neofetch
    fastfetch     # system neofetch
    nitch         # minimal neofetch
    cpufetch      # CPU neofetch
    ramfetch      # RAM neofetch (yes this exists)
    # We need ALL the fetches
  ];
}
