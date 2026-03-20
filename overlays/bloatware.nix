# LarpOS Bloatware Overlay
# Custom packages that make LarpOS even more bloated
final: prev: {
  larpos-bloatware-meter = final.writeShellScriptBin "bloatware-meter" ''
    #!/usr/bin/env bash
    # The LarpOS Bloatware-O-Meter™

    PACKAGES=$(nix-store -qR /run/current-system 2>/dev/null | wc -l)

    echo ""
    echo "  🏋️ LarpOS Bloatware-O-Meter™ 🏋️"
    echo "  ================================"
    echo ""

    if [ "$PACKAGES" -lt 500 ]; then
      LEVEL="Amateur"
      BAR="██░░░░░░░░"
    elif [ "$PACKAGES" -lt 1000 ]; then
      LEVEL="Intermediate"
      BAR="████░░░░░░"
    elif [ "$PACKAGES" -lt 2000 ]; then
      LEVEL="Advanced"
      BAR="██████░░░░"
    elif [ "$PACKAGES" -lt 3000 ]; then
      LEVEL="Expert"
      BAR="████████░░"
    else
      LEVEL="🌟 LarpOS 🌟"
      BAR="██████████"
    fi

    echo "  Packages: $PACKAGES"
    echo "  Level:    $LEVEL"
    echo "  [$BAR] $PACKAGES pkgs"
    echo ""
    echo "  Breakdown:"
    echo "    Nix:     $PACKAGES packages"
    echo "    Snap:    $(snap list 2>/dev/null | tail -n +2 | wc -l || echo '?') packages"
    echo "    Flatpak: $(flatpak list 2>/dev/null | wc -l || echo '?') packages"
    echo "    AppImage: $(find /home -name '*.AppImage' 2>/dev/null | wc -l) files"
    echo ""
  '';

  larpos-motd = final.writeShellScriptBin "larpos-motd" ''
    #!/usr/bin/env bash
    cat << 'EOF'

    ██╗      █████╗ ██████╗ ██████╗  ██████╗ ███████╗
    ██║     ██╔══██╗██╔══██╗██╔══██╗██╔═══██╗██╔════╝
    ██║     ███████║██████╔╝██████╔╝██║   ██║███████╗
    ██║     ██╔══██║██╔══██╗██╔═══╝ ██║   ██║╚════██║
    ███████╗██║  ██║██║  ██║██║     ╚██████╔╝███████║
    ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝      ╚═════╝ ╚══════╝

    The distro nobody asked for. The distro nobody needs.
    The distro EVERYONE deserves.

    Based on NixOS | Powered by Claude Code | Fueled by Bloatware

    EOF
  '';
}
