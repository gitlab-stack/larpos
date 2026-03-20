# LarpOS BusyBox Configuration
# The Swiss Army knife of embedded Linux, now in your desktop distro
# Because sometimes you need 300+ utilities in a single binary
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    busybox

    # Also install toybox because one multi-call binary isn't enough
    toybox
  ];

  # Create a "minimal mode" that uses BusyBox for everything
  # (spoiler: it's still 50GB because of the Nix store)
  environment.etc."busybox-mode/activate.sh" = {
    text = ''
      #!/usr/bin/env bash
      # "Minimal Mode" - Replace all coreutils with BusyBox
      # WARNING: This doesn't actually make LarpOS minimal. Nothing can.

      echo "╔═══════════════════════════════════════════════════╗"
      echo "║   Activating BusyBox Minimal Mode...              ║"
      echo "║                                                    ║"
      echo "║   Replacing GNU coreutils with BusyBox applets    ║"
      echo "║   for that authentic embedded Linux experience     ║"
      echo "║                                                    ║"
      echo "║   Your system is now 0.003% smaller. You're       ║"
      echo "║   welcome.                                         ║"
      echo "║                                                    ║"
      echo "║   Note: VSCode still uses 4GB of RAM.              ║"
      echo "║   Note: Snap is still Snap.                        ║"
      echo "║   Note: You still have 3 browsers.                 ║"
      echo "╚═══════════════════════════════════════════════════╝"

      export PATH="${pkgs.busybox}/bin:$PATH"
      echo "BusyBox mode activated! Try 'busybox --list' to see available applets."
      echo "Applet count: $(busybox --list | wc -l)"
      echo ""
      echo "Fun fact: BusyBox has $(busybox --list | wc -l) applets."
      echo "LarpOS has $(nix-store -qR /run/current-system | wc -l) packages."
      echo "You do the math."
      exec fish
    '';
    mode = "0755";
  };

  # BusyBox httpd for serving our local ad network
  environment.etc."busybox-mode/httpd.conf" = {
    text = ''
      # BusyBox httpd configuration
      # Serving LarpOS advertisements since 2024
      H:/var/www/larpos-ads
      A:*
      /cgi-bin:root
    '';
  };

  # Create BusyBox-powered system info script
  environment.etc."busybox-mode/sysinfo.sh" = {
    text = ''
      #!/usr/bin/env busybox ash
      # LarpOS System Info (BusyBox Edition)

      echo "=== LarpOS System Info (Powered by BusyBox) ==="
      echo ""
      echo "Hostname: $(busybox hostname)"
      echo "Uptime:   $(busybox uptime | busybox sed 's/.*up //' | busybox sed 's/,.*//')"
      echo "Kernel:   $(busybox uname -r)"
      echo "Memory:"
      busybox free -h
      echo ""
      echo "Disk Usage:"
      busybox df -h / /nix /home 2>/dev/null
      echo ""
      echo "Running Processes: $(busybox ps aux | busybox wc -l)"
      echo "Load Average: $(busybox cat /proc/loadavg)"
      echo ""
      echo "BusyBox Version: $(busybox --help 2>&1 | busybox head -1)"
      echo ""
      echo "=== End of BusyBox Report ==="
      echo "(The other 2,846 packages are still installed. BusyBox can't help you there.)"
    '';
    mode = "0755";
  };
}
