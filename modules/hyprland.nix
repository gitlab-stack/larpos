# LarpOS Hyprland Configuration
# The fanciest window manager for the bloatiest distro
{ config, lib, pkgs, inputs, ... }:

{
  # Enable Hyprland
  programs.hyprland = {
    enable = true;
    xwayland.enable = true; # for our legacy X11 bloatware
  };

  # Hyprland and friends
  environment.systemPackages = with pkgs; [
    # Hyprland ecosystem
    hyprpaper        # wallpaper
    hyprpicker       # color picker
    hyprlock         # screen locker
    hypridle         # idle daemon
    hyprshot         # screenshot (we have 5 other screenshot tools too)

    # Status bar (install multiple, let them fight)
    waybar           # the standard
    eww              # widgets in Rust (on brand!)

    # Launchers (we need at least 3)
    wofi             # wayland rofi
    fuzzel           # another launcher
    tofi             # yet another launcher
    bemenu           # and another

    # Notification daemons (plural, because why not)
    dunst            # classic
    mako             # wayland native
    swaynotificationcenter # feature-rich

    # Wallpaper tools (can never have too many)
    swaybg           # simple
    swww             # animated wallpapers (essential)
    waypaper         # GUI wallpaper setter

    # Clipboard
    wl-clipboard
    cliphist         # clipboard history

    # Screen recording
    wf-recorder
    obs-studio       # the big one

    # Screenshots (ALL the tools)
    grim
    slurp
    swappy

    # Other Wayland tools
    wlsunset         # night light
    kanshi           # display profiles
    wlr-randr        # display config
    wlogout          # logout menu
    swaylock-effects # fancy lock screen (yes, alongside hyprlock)
    nwg-look         # GTK settings
    nwg-displays     # display config GUI
    nwg-dock-hyprland # dock

    # For X11 compatibility (some bloatware needs it)
    xwayland
    xdg-utils
    xdg-desktop-portal-hyprland
    xdg-desktop-portal-gtk
  ];

  # Hyprland config
  environment.etc."hypr/hyprland.conf" = {
    text = ''
      # LarpOS Hyprland Configuration
      # "If your config file is under 500 lines, you're not trying hard enough"

      # ===== Monitor Configuration =====
      # Support ALL the monitors
      monitor=,preferred,auto,1
      monitor=eDP-1,1920x1080@60,0x0,1
      monitor=HDMI-A-1,3840x2160@60,1920x0,1.5
      monitor=DP-1,2560x1440@165,auto,1
      # If you have more monitors, LarpOS believes in you

      # ===== General =====
      general {
        gaps_in = 5
        gaps_out = 15
        border_size = 3
        col.active_border = rgba(cba6f7ff) rgba(89b4faff) 45deg
        col.inactive_border = rgba(585b70ff)
        layout = dwindle
        allow_tearing = false # we have enough tearing in our souls
      }

      # ===== Decoration =====
      decoration {
        rounding = 12

        blur {
          enabled = true
          size = 8
          passes = 3
          new_optimizations = true
          xray = false
          noise = 0.01
          contrast = 0.9
          brightness = 0.8
          vibrancy = 0.17
          vibrancy_darkness = 0.0
          popups = true
          popups_ignorealpha = 0.2
        }

        shadow {
          enabled = true
          range = 20
          render_power = 3
          color = rgba(1a1a2eee)
        }

        # Active opacity (make everything slightly transparent because aesthetics)
        active_opacity = 0.95
        inactive_opacity = 0.85
        fullscreen_opacity = 1.0

        dim_inactive = true
        dim_strength = 0.1
      }

      # ===== Animations =====
      # Maximum eye candy (your GPU will thank you)
      animations {
        enabled = true

        bezier = overshot, 0.05, 0.9, 0.1, 1.05
        bezier = smoothOut, 0.36, 0, 0.66, -0.56
        bezier = smoothIn, 0.25, 1, 0.5, 1
        bezier = bounce, 1, 1.6, 0.1, 0.85
        bezier = wind, 0.05, 0.9, 0.1, 1.05
        bezier = winIn, 0.1, 1.1, 0.1, 1.0
        bezier = winOut, 0.3, -0.3, 0, 1

        animation = windows, 1, 6, bounce, slide
        animation = windowsIn, 1, 5, winIn, slide
        animation = windowsOut, 1, 5, winOut, slide
        animation = windowsMove, 1, 5, wind, slide
        animation = border, 1, 10, default
        animation = borderangle, 1, 100, default, loop
        animation = fade, 1, 10, smoothIn
        animation = fadeDim, 1, 10, smoothIn
        animation = workspaces, 1, 5, wind
        animation = specialWorkspace, 1, 5, bounce, slidevert
      }

      # ===== Input =====
      input {
        kb_layout = us
        follow_mouse = 1
        sensitivity = 0
        touchpad {
          natural_scroll = true
          disable_while_typing = true
          tap-to-click = true
        }
      }

      # ===== Gestures =====
      gestures {
        workspace_swipe = true
        workspace_swipe_fingers = 3
        workspace_swipe_distance = 300
        workspace_swipe_invert = true
        workspace_swipe_min_speed_to_force = 30
        workspace_swipe_cancel_ratio = 0.5
      }

      # ===== Dwindle Layout =====
      dwindle {
        pseudotile = true
        preserve_split = true
        no_gaps_when_only = false
        force_split = 2
      }

      # ===== Misc =====
      misc {
        disable_hyprland_logo = false  # actually, keep it. it's pretty
        disable_splash_rendering = false
        force_default_wallpaper = 2    # anime girl wallpaper (hyprland default)
        vfr = true
        vrr = 1
        animate_manual_resizes = true
        animate_mouse_windowdragging = true
        enable_swallow = true
        swallow_regex = ^(kitty|alacritty|foot|wezterm)$
        new_window_takes_over_fullscreen = 2
      }

      # ===== Window Rules =====
      # Rules for our extensive bloatware collection
      windowrulev2 = float, class:^(pavucontrol)$
      windowrulev2 = float, class:^(blueman-manager)$
      windowrulev2 = float, class:^(nm-connection-editor)$
      windowrulev2 = float, class:^(org.kde.polkit-kde-authentication-agent-1)$
      windowrulev2 = float, title:^(LarpOS Age Verification)$
      windowrulev2 = float, title:^(LarpOS Advertisement)$
      windowrulev2 = pin, title:^(LarpOS Advertisement)$
      windowrulev2 = nofocus, title:^(LarpOS Advertisement)$
      windowrulev2 = noshadow, title:^(LarpOS Advertisement)$
      windowrulev2 = float, class:^(larpos-ad)$
      windowrulev2 = size 800 600, class:^(larpos-ad)$
      windowrulev2 = center, class:^(larpos-ad)$

      # Force Opera GX to workspace 1
      windowrulev2 = workspace 1, class:^(opera)$
      # Force Brave to workspace 2
      windowrulev2 = workspace 2, class:^(brave)$
      # Force Edge to workspace 3
      windowrulev2 = workspace 3, class:^(microsoft-edge)$
      # VSCode gets workspace 4 (it needs the space)
      windowrulev2 = workspace 4, class:^(code)$

      # ===== Keybindings =====
      $mod = SUPER

      # Essential
      bind = $mod, Return, exec, kitty
      bind = $mod SHIFT, Return, exec, wezterm
      bind = $mod, Q, killactive,
      bind = $mod SHIFT, Q, exit,
      bind = $mod, E, exec, thunar
      bind = $mod, V, togglefloating,
      bind = $mod, F, fullscreen,
      bind = $mod, P, pseudo,
      bind = $mod, J, togglesplit,

      # Launchers
      bind = $mod, Space, exec, wofi --show drun
      bind = $mod, R, exec, fuzzel
      bind = $mod SHIFT, R, exec, tofi-drun --font-size=14

      # Browsers (one key for each, naturally)
      bind = $mod, B, exec, brave
      bind = $mod SHIFT, B, exec, microsoft-edge
      bind = $mod CTRL, B, exec, opera

      # Screenshots
      bind = , Print, exec, grim -g "$(slurp)" - | wl-copy
      bind = SHIFT, Print, exec, grim - | wl-copy
      bind = $mod, Print, exec, grim -g "$(slurp)" ~/Pictures/Screenshots/$(date +%Y%m%d_%H%M%S).png

      # Claude Code (the most important keybinding)
      bind = $mod, C, exec, kitty -e claude-code .
      bind = $mod SHIFT, C, exec, kitty -e claude-code "fix everything"

      # Window focus
      bind = $mod, left, movefocus, l
      bind = $mod, right, movefocus, r
      bind = $mod, up, movefocus, u
      bind = $mod, down, movefocus, d
      bind = $mod, h, movefocus, l
      bind = $mod, l, movefocus, r
      bind = $mod, k, movefocus, u
      bind = $mod, j, movefocus, d

      # Window movement
      bind = $mod SHIFT, left, movewindow, l
      bind = $mod SHIFT, right, movewindow, r
      bind = $mod SHIFT, up, movewindow, u
      bind = $mod SHIFT, down, movewindow, d
      bind = $mod SHIFT, h, movewindow, l
      bind = $mod SHIFT, l, movewindow, r
      bind = $mod SHIFT, k, movewindow, u
      bind = $mod SHIFT, j, movewindow, d

      # Workspaces (we need 10, one for each bloatware category)
      bind = $mod, 1, workspace, 1
      bind = $mod, 2, workspace, 2
      bind = $mod, 3, workspace, 3
      bind = $mod, 4, workspace, 4
      bind = $mod, 5, workspace, 5
      bind = $mod, 6, workspace, 6
      bind = $mod, 7, workspace, 7
      bind = $mod, 8, workspace, 8
      bind = $mod, 9, workspace, 9
      bind = $mod, 0, workspace, 10

      # Move windows to workspaces
      bind = $mod SHIFT, 1, movetoworkspace, 1
      bind = $mod SHIFT, 2, movetoworkspace, 2
      bind = $mod SHIFT, 3, movetoworkspace, 3
      bind = $mod SHIFT, 4, movetoworkspace, 4
      bind = $mod SHIFT, 5, movetoworkspace, 5
      bind = $mod SHIFT, 6, movetoworkspace, 6
      bind = $mod SHIFT, 7, movetoworkspace, 7
      bind = $mod SHIFT, 8, movetoworkspace, 8
      bind = $mod SHIFT, 9, movetoworkspace, 9
      bind = $mod SHIFT, 0, movetoworkspace, 10

      # Special workspace (scratchpad)
      bind = $mod, S, togglespecialworkspace, magic
      bind = $mod SHIFT, S, movetoworkspace, special:magic

      # Resize mode
      bind = $mod, R, submap, resize
      submap = resize
      binde = , right, resizeactive, 10 0
      binde = , left, resizeactive, -10 0
      binde = , up, resizeactive, 0 -10
      binde = , down, resizeactive, 0 10
      bind = , escape, submap, reset
      submap = reset

      # Mouse bindings
      bindm = $mod, mouse:272, movewindow
      bindm = $mod, mouse:273, resizewindow

      # Volume
      binde = , XF86AudioRaiseVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+
      binde = , XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
      bind = , XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
      bind = , XF86AudioMicMute, exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle

      # Brightness
      binde = , XF86MonBrightnessUp, exec, brightnessctl set +5%
      binde = , XF86MonBrightnessDown, exec, brightnessctl set 5%-

      # Media
      bind = , XF86AudioPlay, exec, playerctl play-pause
      bind = , XF86AudioNext, exec, playerctl next
      bind = , XF86AudioPrev, exec, playerctl previous
      bind = , XF86AudioStop, exec, playerctl stop

      # ===== Autostart =====
      # Start ALL the things
      exec-once = waybar
      exec-once = hyprpaper
      exec-once = dunst
      exec-once = swww-daemon
      exec-once = wl-paste --type text --watch cliphist store
      exec-once = wl-paste --type image --watch cliphist store
      exec-once = /usr/lib/polkit-kde-authentication-agent-1
      exec-once = hypridle
      exec-once = wlsunset -l 40.7 -L -74.0
      exec-once = nm-applet --indicator
      exec-once = blueman-applet

      # Start the LarpOS ad service
      exec-once = /run/current-system/sw/bin/larpos-ad-daemon &

      # Start the age verification on first login
      exec-once = /run/current-system/sw/bin/larpos-age-verify

      # Open a terminal with fastfetch because that's what we do
      exec-once = kitty -e bash -c "fastfetch && exec fish"

      # Pre-open all browsers (they need time to warm up)
      # exec-once = brave
      # exec-once = microsoft-edge
      # exec-once = opera

      # Pre-open VSCode (it needs even more time)
      # exec-once = code
    '';
  };

  # Waybar configuration
  environment.etc."xdg/waybar/config.jsonc" = {
    text = builtins.toJSON {
      layer = "top";
      position = "top";
      height = 36;
      spacing = 4;
      modules-left = [ "hyprland/workspaces" "hyprland/submap" "hyprland/window" ];
      modules-center = [ "clock" ];
      modules-right = [
        "custom/bloat-counter"
        "custom/ad-counter"
        "cpu"
        "memory"
        "disk"
        "temperature"
        "network"
        "pulseaudio"
        "bluetooth"
        "battery"
        "tray"
        "custom/notification"
      ];

      "custom/bloat-counter" = {
        exec = "echo $(nix-store -qR /run/current-system 2>/dev/null | wc -l) pkgs";
        interval = 3600;
        format = "📦 {}";
        tooltip-format = "LarpOS Bloatware Counter";
      };

      "custom/ad-counter" = {
        exec = "cat /tmp/larpos-ad-count 2>/dev/null || echo 0";
        interval = 60;
        format = "📢 {} ads";
        tooltip-format = "Ads shown this session";
      };

      cpu = {
        format = "🖥️ {usage}%";
        tooltip = true;
        interval = 2;
      };

      memory = {
        format = "🧠 {percentage}%";
        tooltip-format = "{used:0.1f}GiB / {total:0.1f}GiB used";
      };

      disk = {
        format = "💾 {percentage_used}%";
        path = "/";
        tooltip-format = "{used} / {total} ({percentage_used}% - mostly nix store)";
      };

      clock = {
        format = "🕐 {:%H:%M | %a %b %d}";
        tooltip-format = "<tt><small>{calendar}</small></tt>";
        calendar = {
          mode = "month";
          "mode-mon-col" = 3;
          "on-scroll" = 1;
        };
      };

      network = {
        format-wifi = "📶 {signalStrength}%";
        format-ethernet = "🔌 {ipaddr}";
        format-disconnected = "❌ Disconnected";
        tooltip-format = "{ifname}: {ipaddr}/{cidr}\nVPNs active: 3 (probably)";
      };

      pulseaudio = {
        format = "🔊 {volume}%";
        format-muted = "🔇 Muted";
        "on-click" = "pavucontrol";
      };

      battery = {
        format = "🔋 {capacity}%";
        format-charging = "⚡ {capacity}%";
        format-critical = "🪫 {capacity}% (bloatware draining fast)";
        states = {
          warning = 30;
          critical = 15;
        };
      };
    };
  };
}
