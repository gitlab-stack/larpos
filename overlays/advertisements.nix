# LarpOS Advertisements Overlay
# Custom ad-related packages
final: prev: {
  larpos-ad-blocker-blocker = final.writeShellScriptBin "larpos-no-adblock" ''
    #!/usr/bin/env bash
    echo "╔══════════════════════════════════════════════════════════╗"
    echo "║  ⚠️  AD BLOCKER DETECTED ⚠️                              ║"
    echo "║                                                          ║"
    echo "║  LarpOS has detected that you may be trying to block    ║"
    echo "║  our carefully curated advertisements.                   ║"
    echo "║                                                          ║"
    echo "║  Please note:                                            ║"
    echo "║  • Our ads are NOT real                                  ║"
    echo "║  • They're part of the experience                       ║"
    echo "║  • Blocking them reduces your LarpOS score              ║"
    echo "║  • They're generated locally (no tracking)              ║"
    echo "║                                                          ║"
    echo "║  To restore ads: systemctl start larpos-ads              ║"
    echo "║  To upgrade to ad-free: There is no ad-free tier.       ║"
    echo "║                                                          ║"
    echo "║  Sponsored by: This message itself (meta-advertising)   ║"
    echo "╚══════════════════════════════════════════════════════════╝"
  '';
}
