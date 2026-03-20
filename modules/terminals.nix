# LarpOS Terminal Emulator Collection
# One terminal is boring. Seven terminals is a lifestyle.
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # === The GPU-Accelerated Squad ===
    kitty           # the default (fast, GPU-accelerated, configurable)
    alacritty       # Rust-based, minimal, fast
    wezterm         # Rust-based, feature-rich, multiplexer built-in
    rio             # Rust-based, WebGPU-powered

    # === The Classics ===
    foot            # Wayland-native, minimal
    gnome-terminal  # GNOME's terminal
    kdePackages.konsole # KDE's terminal
    xfce.xfce4-terminal # XFCE's terminal
    mate.mate-terminal  # MATE's terminal
    lxqt.qterminal     # LXQt's terminal
    xterm           # THE classic
    rxvt-unicode    # urxvt, for the old school

    # === The Hipster Terminals ===
    cool-retro-term # CRT terminal effect (essential for aesthetics)
    contour         # another modern terminal
    # ghostty       # Zig-based terminal by Mitchell Hashimoto
    # zed-terminal  # Zed's terminal

    # === Terminal Multiplexers ===
    tmux            # the standard
    screen          # the classic
    zellij          # the Rust rewrite (obviously)
    byobu           # tmux/screen wrapper

    # === Terminal Utilities ===
    asciinema       # record terminal sessions
    termtosvg       # terminal to SVG
    vhs             # terminal GIF recorder
    ttyd            # share terminal over web
    gotty           # another terminal over web
    tmate           # instant terminal sharing
    mosh            # mobile shell (SSH replacement)
    eternal-terminal # another SSH replacement
  ];

  # Kitty configuration
  environment.etc."skel/.config/kitty/kitty.conf" = {
    text = ''
      # LarpOS Kitty Configuration
      # The default terminal for the default bloated distro

      # Font
      font_family      JetBrainsMono Nerd Font
      bold_font        auto
      italic_font      auto
      bold_italic_font auto
      font_size        12.0

      # Theme - Catppuccin Mocha
      include current-theme.conf

      # Window
      window_padding_width 8
      background_opacity 0.92
      dynamic_background_opacity yes
      confirm_os_window_close 0

      # Cursor
      cursor_shape beam
      cursor_beam_thickness 1.5
      cursor_blink_interval 0.5

      # Scrollback
      scrollback_lines 10000
      scrollback_pager bat --paging=always

      # URLs
      url_style curly
      detect_urls yes
      open_url_with default

      # Bell
      enable_audio_bell no
      visual_bell_duration 0.1
      visual_bell_color #f38ba8

      # Tabs
      tab_bar_style powerline
      tab_powerline_style slanted

      # Shell
      shell fish

      # Performance
      repaint_delay 10
      input_delay 3
      sync_to_monitor yes

      # Keybindings
      map ctrl+shift+enter new_window
      map ctrl+shift+t new_tab
      map ctrl+shift+left previous_tab
      map ctrl+shift+right next_tab
      map ctrl+shift+equal change_font_size all +1.0
      map ctrl+shift+minus change_font_size all -1.0
      map ctrl+shift+0 change_font_size all 0
    '';
  };
}
