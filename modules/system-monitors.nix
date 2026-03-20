# LarpOS System Monitors
# 8 different ways to watch your system struggle under the bloat
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    htop             # the classic
    btop             # the modern one
    bottom           # the Rust one
    zenith           # another Rust one
    # glances        # the Python one
    nmon             # the IBM one
    atop             # the logging one
    iotop            # I/O monitor
    iftop            # network monitor
    nethogs          # per-process network
    bmon             # bandwidth monitor
    bandwhich        # Rust bandwidth monitor
    nvtop            # GPU monitor
    powertop         # power monitor
    sysstat          # system statistics
    dstat            # versatile resource statistics
    ctop             # container monitor
    lazydocker       # Docker TUI
    k9s              # Kubernetes TUI
    ncdu             # disk usage
    diskonaut        # Rust disk usage
    dust             # another Rust disk usage
    gdu              # Go disk usage
    duf              # disk free (Rust-like)
    procs            # Rust ps
    lsof             # list open files
    conky            # desktop widget monitor
    mission-center   # GNOME system monitor
    gnome-system-monitor # another GNOME system monitor
  ];
}
