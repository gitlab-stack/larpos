# LarpOS Services
# Every service you might ever need (running simultaneously)
{ config, lib, pkgs, ... }:

{
  # === Printing (because paper still exists) ===
  services.printing = {
    enable = true;
    drivers = with pkgs; [ gutenprint hplip ];
  };

  # === Scanning ===
  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.sane-airscan ];
  };

  # === Locate (find ALL the files) ===
  services.locate = {
    enable = true;
    package = pkgs.mlocate;
    interval = "hourly"; # re-index every hour (for our rapidly growing file count)
  };

  # === Cron (for scheduled tasks) ===
  services.cron = {
    enable = true;
    systemCronJobs = [
      # Show a "fun fact" every hour
      "0 * * * * larper /run/current-system/sw/bin/larpos-show-ad"
      # Count packages daily
      "0 0 * * * root echo $(nix-store -qR /run/current-system | wc -l) > /tmp/larpos-package-count"
    ];
  };

  # === Flatpak auto-update ===
  systemd.services.flatpak-update = {
    description = "Flatpak Auto-Update";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.flatpak}/bin/flatpak update -y";
    };
  };
  systemd.timers.flatpak-update = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "daily";
      Persistent = true;
    };
  };

  # === Fwupd (firmware updates) ===
  services.fwupd.enable = true;

  # === Thermald (thermal management for all our bloatware heat) ===
  services.thermald.enable = true;

  # === TLP (power management) ===
  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      # On battery, save power. On AC, MAXIMUM BLOAT.
    };
  };

  # === Upower ===
  services.upower.enable = true;

  # === Geoclue (location services) ===
  services.geoclue2.enable = true;

  # === GNOME Keyring ===
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.sddm.enableGnomeKeyring = true;

  # === Polkit ===
  security.polkit.enable = true;

  # === D-Bus ===
  services.dbus.enable = true;

  # === Udisks2 (disk management) ===
  services.udisks2.enable = true;

  # === GVfs (virtual filesystem) ===
  services.gvfs.enable = true;

  # === Tumbler (thumbnails) ===
  services.tumbler.enable = true;

  # === Earlyoom (OOM killer for when our bloatware eats all RAM) ===
  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5; # kill something when under 5% free
    freeSwapThreshold = 5;
    enableNotifications = true;
    extraArgs = [
      "--avoid '(^|/)(sshd|systemd|s6)$'"
      "--prefer '(^|/)(snap|electron|chrome)$'" # sacrifice Snap and Electron first
    ];
  };

  # === Timesyncd ===
  services.timesyncd.enable = true;

  # === Journald ===
  services.journald.extraConfig = ''
    SystemMaxUse=4G
    MaxRetentionSec=1month
    # 4GB of logs should be enough... right?
  '';

  # === Plex (media server for... reasons) ===
  # services.plex.enable = true;

  # === Jellyfin (open source Plex) ===
  services.jellyfin.enable = true;
}
