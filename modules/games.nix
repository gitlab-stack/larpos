# LarpOS Gaming Configuration
# Because a bloated distro needs bloated games
{ config, lib, pkgs, ... }:

{
  # Enable Steam
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  # Enable Gamemode
  programs.gamemode.enable = true;

  environment.systemPackages = with pkgs; [
    # === Game Platforms ===
    steam              # THE platform
    steam-run          # for running non-NixOS games
    lutris             # game manager
    heroic             # Epic/GOG/Amazon launcher
    bottles            # Wine manager for games
    prismlauncher      # Minecraft launcher
    # itch             # itch.io client
    retroarch          # retro gaming

    # === Wine & Proton ===
    wine
    wine64
    winetricks
    protontricks
    protonup-qt        # Proton-GE manager
    dxvk               # DirectX to Vulkan

    # === Open Source Games ===
    # OpenClaw is in openclaw.nix
    zeroad             # 0 A.D. (historical RTS)
    wesnoth            # Battle for Wesnoth
    openttd            # Transport Tycoon Deluxe
    openra             # Red Alert / C&C
    openarena          # Quake 3
    xonotic            # fast-paced FPS
    supertuxkart       # kart racing
    superTux           # platformer
    openspades         # Ace of Spades
    minetest           # Minecraft-ish
    endless-sky        # space trading
    hedgewars          # Worms clone
    pingus             # Lemmings clone
    teeworlds          # 2D shooter
    spring             # RTS engine
    # widelands        # settlers-like
    # freeorion        # 4X space game
    # megaglest        # RTS

    # === Classic Game Engines ===
    scummvm            # LucasArts games
    dosbox-staging     # DOS games
    gzdoom             # Doom
    crispy-doom        # more Doom
    prboom-plus        # even more Doom
    darkplaces         # Quake
    openmw             # Morrowind
    opentyrian         # Tyrian

    # === Game Dev Tools ===
    godot_4            # game engine
    # unityhub         # Unity
    tiled              # tile map editor
    ldtk               # level designer
    aseprite           # pixel art (or libresprite)
    # libresprite      # free Aseprite

    # === Emulators (for retro gaming) ===
    retroarch          # multi-system
    mgba               # GBA
    desmume            # DS
    dolphin-emu        # GameCube/Wii
    # ppsspp           # PSP
    # rpcs3            # PS3
    pcsx2              # PS2
    # cemu             # Wii U
    # ryujinx          # Switch
    # citra            # 3DS (RIP)
    snes9x             # SNES
    # mupen64plus      # N64
    fceux              # NES
    hatari             # Atari ST
    vice               # C64
    # fs-uae           # Amiga

    # === Gaming Utilities ===
    mangohud           # FPS overlay
    goverlay           # MangoHud config GUI
    # gameconqueror    # cheat engine for Linux
    antimicrox         # gamepad to keyboard mapper
    # sc-controller    # Steam Controller config
    xboxdrv            # Xbox controller driver
    joystick           # joystick tools
    evtest             # input event testing
  ];

  # Gaming optimizations (lol, "optimizations" on LarpOS)
  boot.kernel.sysctl = {
    # For gaming performance
    "vm.max_map_count" = 2147483642; # for large games
  };

  # Xbox controller support
  hardware.xpadneo.enable = true;

  # Game mode environment
  environment.etc."gamemode.ini" = {
    text = ''
      [general]
      renice = 10
      softrealtime = auto
      reaper_freq = 5
      inhibit_screensaver = 1

      [gpu]
      apply_gpu_optimisations = accept-responsibility
      gpu_device = 0
      amd_performance_level = high

      [custom]
      start = notify-send "GameMode" "LarpOS Gaming Mode: ACTIVATED. Ads paused (just kidding)."
      end = notify-send "GameMode" "LarpOS Gaming Mode: Deactivated. Ads resumed."
    '';
  };
}
