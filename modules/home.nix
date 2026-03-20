# LarpOS Home Manager Configuration
# Because system-level bloat wasn't enough, we need USER-level bloat too
{ config, pkgs, lib, inputs, ... }:

{
  home.username = "larper";
  home.homeDirectory = "/home/larper";
  home.stateVersion = "24.11";

  # Let Home Manager manage itself
  programs.home-manager.enable = true;

  # === Starship Prompt ===
  programs.starship = {
    enable = true;
    settings = {
      format = lib.concatStrings [
        "[░▒▓](#a6da95)"
        "[  ](bg:#a6da95 fg:#090c0c)"
        "[](bg:#394260 fg:#a6da95)"
        "$directory"
        "[](fg:#394260 bg:#212736)"
        "$git_branch"
        "$git_status"
        "[](fg:#212736 bg:#1d2230)"
        "$rust"
        "$python"
        "$nodejs"
        "$nix_shell"
        "[](fg:#1d2230)"
        "\n$character"
      ];

      directory = {
        style = "fg:#e3e5e5 bg:#394260";
        format = "[ $path ]($style)";
        truncation_length = 3;
        truncation_symbol = ".../";
      };

      git_branch = {
        symbol = "";
        style = "bg:#212736";
        format = "[[ $symbol $branch ](fg:#769ff0 bg:#212736)]($style)";
      };

      git_status = {
        style = "bg:#212736";
        format = "[[($all_status$ahead_behind )](fg:#769ff0 bg:#212736)]($style)";
      };

      rust = {
        symbol = "🦀";
        style = "bg:#1d2230";
        format = "[[ $symbol ($version) ](fg:#f38ba8 bg:#1d2230)]($style)";
      };

      python = {
        symbol = "🐍";
        style = "bg:#1d2230";
        format = "[[ $symbol ($version) ](fg:#a6e3a1 bg:#1d2230)]($style)";
      };

      nodejs = {
        symbol = "";
        style = "bg:#1d2230";
        format = "[[ $symbol ($version) ](fg:#a6da95 bg:#1d2230)]($style)";
      };

      nix_shell = {
        symbol = "❄️";
        style = "bg:#1d2230";
        format = "[[ $symbol ($name) ](fg:#89b4fa bg:#1d2230)]($style)";
      };

      character = {
        success_symbol = "[❯](bold #a6e3a1)";
        error_symbol = "[❯](bold #f38ba8)";
      };
    };
  };

  # === Git Configuration ===
  programs.git = {
    enable = true;
    userName = "LarpOS User";
    userEmail = "larper@larpos.dev";
    delta.enable = true; # Rust diff tool
    extraConfig = {
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      core.editor = "nvim";
      diff.colorMoved = "default";
      merge.conflictStyle = "diff3";
    };
    aliases = {
      st = "status";
      co = "checkout";
      br = "branch";
      ci = "commit";
      lg = "log --oneline --graph --decorate --all";
      yeet = "push --force-with-lease";
      yoink = "pull --rebase";
      oops = "commit --amend --no-edit";
      nope = "checkout -- .";
      stash-all = "stash save --include-untracked";
    };
  };

  # === Direnv ===
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # === Atuin (shell history in Rust) ===
  programs.atuin = {
    enable = true;
    settings = {
      auto_sync = false;
      search_mode = "fuzzy";
      style = "compact";
    };
  };

  # === Zoxide (cd replacement in Rust) ===
  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };

  # === fzf ===
  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
    defaultOptions = [
      "--height=50%"
      "--layout=reverse"
      "--border=rounded"
      "--preview-window=right:60%"
    ];
  };

  # === Bat (cat replacement in Rust) ===
  programs.bat = {
    enable = true;
    config = {
      theme = "Catppuccin Mocha";
      italic-text = "always";
      paging = "auto";
    };
  };

  # === Alacritty ===
  programs.alacritty = {
    enable = true;
    settings = {
      font = {
        normal.family = "JetBrainsMono Nerd Font";
        size = 12.0;
      };
      window = {
        opacity = 0.92;
        padding = { x = 8; y = 8; };
        dynamic_padding = true;
      };
      # Colors handled by Stylix/Catppuccin
    };
  };

  # === WezTerm ===
  programs.wezterm = {
    enable = true;
    extraConfig = ''
      local config = wezterm.config_builder()
      config.font = wezterm.font('JetBrainsMono Nerd Font')
      config.font_size = 12.0
      config.default_prog = { 'fish' }
      config.window_background_opacity = 0.92
      config.color_scheme = 'Catppuccin Mocha'
      config.hide_tab_bar_if_only_one_tab = true
      config.window_padding = { left = 8, right = 8, top = 8, bottom = 8 }
      return config
    '';
  };

  # === Tmux ===
  programs.tmux = {
    enable = true;
    shell = "${pkgs.fish}/bin/fish";
    terminal = "tmux-256color";
    mouse = true;
    keyMode = "vi";
    baseIndex = 1;
    escapeTime = 0;
    historyLimit = 50000;
    plugins = with pkgs.tmuxPlugins; [
      sensible
      yank
      resurrect
      continuum
      catppuccin
      tmux-fzf
      vim-tmux-navigator
    ];
    extraConfig = ''
      set -g status-position top
      set -g @catppuccin_flavour 'mocha'
      set -g @continuum-restore 'on'
    '';
  };

  # === Home packages (user-level bloat) ===
  home.packages = with pkgs; [
    # Tools that didn't fit elsewhere
    bitwarden-cli    # password manager CLI
    speedtest-cli    # internet speed test
    wtf              # personal dashboard
    # glances        # system monitor
    cheat            # cheatsheets
    tldr             # simplified man pages
    navi             # interactive cheatsheet
  ];

  # === XDG directories ===
  xdg = {
    enable = true;
    userDirs = {
      enable = true;
      createDirectories = true;
      desktop = "$HOME/Desktop";
      documents = "$HOME/Documents";
      download = "$HOME/Downloads";
      music = "$HOME/Music";
      pictures = "$HOME/Pictures";
      publicShare = "$HOME/Public";
      templates = "$HOME/Templates";
      videos = "$HOME/Videos";
      extraConfig = {
        XDG_SCREENSHOTS_DIR = "$HOME/Pictures/Screenshots";
        XDG_PROJECTS_DIR = "$HOME/Projects";
        XDG_GAMES_DIR = "$HOME/Games";
      };
    };
    mimeApps = {
      enable = true;
      defaultApplications = {
        "text/html" = "brave-browser.desktop";
        "x-scheme-handler/http" = "brave-browser.desktop";
        "x-scheme-handler/https" = "brave-browser.desktop";
        "application/pdf" = "org.gnome.Evince.desktop";
        "image/png" = "imv.desktop";
        "image/jpeg" = "imv.desktop";
        "video/mp4" = "mpv.desktop";
        "audio/mpeg" = "spotify.desktop";
      };
    };
  };

  # === Desktop entries for LarpOS tools ===
  xdg.desktopEntries = {
    larpos-config = {
      name = "LarpOS Config (Claude Code)";
      comment = "Edit LarpOS configuration with Claude Code";
      exec = "kitty -e claude-code /etc/nixos";
      terminal = false;
      categories = [ "System" "Settings" ];
    };

    larpos-age-verify = {
      name = "Re-run Age Verification";
      comment = "Because once wasn't enough";
      exec = "larpos-age-verify";
      terminal = false;
      categories = [ "System" ];
    };

    larpos-bloat-stats = {
      name = "LarpOS Bloat Statistics";
      comment = "See how bloated your system is";
      exec = "kitty -e bash -c '/etc/larpos-bloat-stats.sh; read'";
      terminal = false;
      categories = [ "System" ];
    };
  };

  # === Cursor theme ===
  home.pointerCursor = {
    name = "catppuccin-mocha-dark-cursors";
    package = pkgs.catppuccin-cursors.mochaDark;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  # === GTK ===
  gtk = {
    enable = true;
    theme = {
      name = "catppuccin-mocha-mauve-standard+default";
      package = pkgs.catppuccin-gtk.override {
        accents = [ "mauve" ];
        variant = "mocha";
      };
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.catppuccin-papirus-folders;
    };
    font = {
      name = "Inter";
      size = 11;
    };
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = true;
    };
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = true;
    };
  };

  # === Qt ===
  qt = {
    enable = true;
    platformTheme.name = "kvantum";
    style.name = "kvantum";
  };
}
