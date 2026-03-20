# LarpOS OpenClaw Configuration
# Captain Claw DESERVES to be free!
# OpenClaw is an open-source reimplementation of Captain Claw (1997)
{ config, lib, pkgs, ... }:

let
  # Build OpenClaw from source
  openclaw = pkgs.stdenv.mkDerivation rec {
    pname = "openclaw";
    version = "unstable-2024-01-01";

    src = pkgs.fetchFromGitHub {
      owner = "pjasicek";
      repo = "OpenClaw";
      rev = "master";
      sha256 = lib.fakeSha256;
    };

    nativeBuildInputs = with pkgs; [
      cmake
      pkg-config
    ];

    buildInputs = with pkgs; [
      SDL2
      SDL2_image
      SDL2_mixer
      SDL2_ttf
      SDL2_gfx
      tinyxml-2
      zlib
    ];

    meta = with lib; {
      description = "Open source reimplementation of Captain Claw (1997) - LarpOS Edition";
      homepage = "https://github.com/pjasicek/OpenClaw";
      license = licenses.gpl3;
      platforms = platforms.linux;
    };
  };

  # Also build a Rust version because RIIR
  openclaw-rs = pkgs.rustPlatform.buildRustPackage rec {
    pname = "openclaw-rs";
    version = "0.1.0-larpos";

    src = ./. + "/../rust-rewrites/openclaw-rs";

    cargoHash = lib.fakeSha256;

    nativeBuildInputs = with pkgs; [ pkg-config ];
    buildInputs = with pkgs; [ SDL2 SDL2_image SDL2_mixer SDL2_ttf ];

    meta = with lib; {
      description = "OpenClaw rewritten in Rust (because LarpOS)";
      license = licenses.gpl3;
    };
  };
in
{
  environment.systemPackages = with pkgs; [
    openclaw

    # Also install other classic game engines while we're at it
    opentyrian     # Tyrian
    openttd        # Transport Tycoon
    openra         # Red Alert / C&C / Dune 2000
    openmw         # Morrowind
    openarena      # Quake 3 Arena
    openspades     # Ace of Spades
    # openloco     # Locomotion
    zeroad         # 0 A.D. (RTS)
    wesnoth        # Battle for Wesnoth
    # openxcom     # X-COM
    # openjk       # Jedi Knight
    # openrct2     # RollerCoaster Tycoon 2

    # Other classic game engines
    scummvm        # LucasArts adventures
    dosbox         # DOS games
    dosbox-staging # better DOS games

    # Doom engines (ALL of them)
    gzdoom         # modern Doom
    # chocolate-doom # faithful Doom
    crispy-doom    # slightly enhanced Doom
    prboom-plus    # boom-compatible Doom

    # Quake engines
    darkplaces     # Quake engine

    # SDL for game dev
    SDL2
    SDL2_image
    SDL2_mixer
    SDL2_ttf
    SDL2_gfx
  ];

  # OpenClaw desktop entry
  environment.etc."skel/.local/share/applications/openclaw.desktop" = {
    text = ''
      [Desktop Entry]
      Name=OpenClaw (LarpOS Edition)
      Comment=Captain Claw lives! Open source reimplementation of the 1997 classic.
      Exec=openclaw
      Icon=openclaw
      Terminal=false
      Type=Application
      Categories=Game;ActionGame;
      Keywords=claw;captain;platformer;retro;
      StartupNotify=true
      X-LarpOS-Bloatware=true
      X-LarpOS-Category=essential-gaming
    '';
  };

  # OpenClaw launch wrapper with LarpOS branding
  environment.etc."openclaw-wrapper.sh" = {
    text = ''
      #!/usr/bin/env bash
      echo "╔═══════════════════════════════════════════════════════════╗"
      echo "║                   🐱 OpenClaw 🐱                          ║"
      echo "║                                                            ║"
      echo "║   Captain Claw (1997) - Open Source Reimplementation      ║"
      echo "║   Now available on LarpOS!                                 ║"
      echo "║                                                            ║"
      echo "║   Fun fact: This game is from 1997, the same year         ║"
      echo "║   that Python 2 was still in its infancy.                  ║"
      echo "║   Both are alive and well on LarpOS.                       ║"
      echo "║                                                            ║"
      echo "║   Rust rewrite status: In Progress (check back in 2027)   ║"
      echo "╚═══════════════════════════════════════════════════════════╝"
      echo ""
      exec openclaw "$@"
    '';
    mode = "0755";
  };
}
