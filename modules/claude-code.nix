# LarpOS Claude Code Integration
# "based on NixOS so you can use claude code to edit the multitude of config files"
# The AI that manages the chaos
{ config, lib, pkgs, ... }:

let
  # Claude Code config file counter
  config-counter = pkgs.writeShellScriptBin "larpos-config-count" ''
    #!/usr/bin/env bash
    echo "╔══════════════════════════════════════════════════════════╗"
    echo "║  LarpOS Configuration File Census                       ║"
    echo "╠══════════════════════════════════════════════════════════╣"
    NIX_FILES=$(find /etc/nixos -name '*.nix' 2>/dev/null | wc -l)
    HOME_CONFIGS=$(find ~/.config -type f 2>/dev/null | wc -l)
    ETC_FILES=$(find /etc -type f 2>/dev/null | wc -l)
    echo "║  Nix config files:    $NIX_FILES"
    echo "║  Home config files:   $HOME_CONFIGS"
    echo "║  /etc files:          $ETC_FILES"
    echo "║  Total:               $((NIX_FILES + HOME_CONFIGS + ETC_FILES))"
    echo "║                                                          ║"
    echo "║  Claude Code's opinion: 'Send help.'                    ║"
    echo "╚══════════════════════════════════════════════════════════╝"
  '';

  # Claude Code wrapper with LarpOS branding
  claude-wrapper = pkgs.writeShellScriptBin "claude-code" ''
    #!/usr/bin/env bash
    # LarpOS Claude Code Wrapper
    # Adds important context for Claude about your LarpOS installation

    echo "🤖 Launching Claude Code for LarpOS..."
    echo "   Config files detected: $(find /etc/nixos -name '*.nix' 2>/dev/null | wc -l) Nix files"
    echo "   Packages installed: $(nix-store -qR /run/current-system 2>/dev/null | wc -l)"
    echo "   Bloat level: Maximum"
    echo ""

    # Create a CLAUDE.md if it doesn't exist
    if [ ! -f "./CLAUDE.md" ]; then
      cat > ./CLAUDE.md << 'CLAUDEMD'
    # LarpOS Configuration

    This is a LarpOS installation. LarpOS is based on NixOS and features:

    - Fish as the default shell
    - S6 supervision alongside systemd
    - BusyBox for that embedded feel
    - Hyprland as the window manager
    - Opera GX, Brave, and Edge browsers
    - VSCode with 500+ plugins
    - Python 2 as the default Python (intentional)
    - Snap as a package manager (alongside Nix and Flatpak)
    - All coreutils replaced with Rust alternatives
    - OpenClaw (Captain Claw reimplementation)
    - An age verification system (fake but thorough)
    - An advertisement engine (very real and very annoying)
    - Approximately 3,000 packages
    - Maximum bloat

    ## Important Notes
    - Python 2 being the default is a FEATURE, not a bug
    - The 3 VPNs running simultaneously is intentional
    - Yes, we have 15+ browsers installed
    - The ad system cannot be disabled (it's a feature)
    - S6 supervises services that systemd also supervises (redundancy!)
    - Fish shell aliases replace most commands with Rust alternatives

    ## Common Tasks
    - `nixos-rebuild switch --flake .#` - rebuild the system
    - `larpos-config-count` - count config files
    - `larpos-show-ad` - manually trigger an advertisement
    - `larpos-age-verify` - re-run age verification
    CLAUDEMD
    fi

    exec claude "$@"
  '';
in
{
  environment.systemPackages = [
    claude-wrapper
    config-counter
    pkgs.git # Claude Code needs git
    pkgs.gh  # and GitHub CLI
  ];

  # CLAUDE.md for the system configuration
  environment.etc."nixos/CLAUDE.md" = {
    text = ''
      # LarpOS System Configuration

      This NixOS configuration is called LarpOS.
      It is the most bloated NixOS configuration ever created.
      This is intentional. Do not attempt to "optimize" it.

      ## Architecture
      - flake.nix: Main entry point
      - modules/: Configuration modules (there are many)
      - overlays/: Nix overlays for custom packages
      - scripts/: Helper scripts
      - rust-rewrites/: Rust rewrites of things that didn't need rewriting

      ## Philosophy
      - More is more
      - Redundancy is a feature
      - Every program should be rewritten in Rust
      - Python 2 is eternal
      - Snap on NixOS is an act of rebellion
      - Fish shell is the way

      ## DO NOT
      - Remove Python 2
      - Remove any of the 15+ browsers
      - Disable the ad system
      - Reduce the number of VSCode extensions
      - Question the existence of S6 alongside systemd
      - Run nix-collect-garbage (the store is sacred)
    '';
  };
}
