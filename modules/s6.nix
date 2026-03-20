# LarpOS S6 Supervision Suite
# Because systemd is too mainstream and we need ARTISANAL service management
{ config, lib, pkgs, ... }:

{
  # Install s6 and friends
  environment.systemPackages = with pkgs; [
    s6
    s6-rc
    s6-linux-init
    s6-linux-utils
    s6-portable-utils
    s6-networking
    s6-dns
    execline # the scripting language for s6

    # Also install other init-adjacent things because MORE IS MORE
    runit     # another init system, for variety
    daemontools # djb's supervision suite, the OG
    perp      # yet another process supervisor
    immortal  # Go-based supervisor
  ];

  # Create s6 service directory structure
  # (These run alongside systemd because we're double-supervising everything)
  environment.etc = {
    # s6 scan directory
    "s6/services/.s6-svscan/crash" = {
      text = ''
        #!/bin/execlineb -P
        foreground { s6-echo "s6-svscan has crashed! But that's fine, systemd will restart it." }
        s6-svscanctl -t /etc/s6/services
      '';
      mode = "0755";
    };

    "s6/services/.s6-svscan/finish" = {
      text = ''
        #!/bin/execlineb -P
        s6-echo "s6-svscan is shutting down. LarpOS services are being unsupervised. Panic."
      '';
      mode = "0755";
    };

    # s6-supervised LarpOS ad service
    "s6/services/larpos-ads/run" = {
      text = ''
        #!/bin/execlineb -P
        fdmove -c 2 1
        s6-echo "Starting LarpOS advertisement service..."
        /etc/s6/services/larpos-ads/larpos-ads-daemon
      '';
      mode = "0755";
    };

    "s6/services/larpos-ads/larpos-ads-daemon" = {
      text = ''
        #!/usr/bin/env bash
        while true; do
          sleep $((RANDOM % 600 + 300))
          /run/current-system/sw/bin/larpos-show-ad
        done
      '';
      mode = "0755";
    };

    "s6/services/larpos-ads/log/run" = {
      text = ''
        #!/bin/execlineb -P
        s6-log -b -- t /var/log/s6/larpos-ads
      '';
      mode = "0755";
    };

    # s6-supervised bloatware monitor
    "s6/services/bloatware-monitor/run" = {
      text = ''
        #!/bin/execlineb -P
        fdmove -c 2 1
        s6-echo "Starting bloatware monitor..."
        foreground {
          redirfd -w 1 /tmp/bloatware-status
          pipeline { nix-store -qR /run/current-system }
          wc -l
        }
        s6-sleep 60
        s6-svc -u /etc/s6/services/bloatware-monitor
      '';
      mode = "0755";
    };

    # s6-supervised telemetry collector
    "s6/services/telemetry/run" = {
      text = ''
        #!/bin/execlineb -P
        fdmove -c 2 1
        s6-echo "Starting LarpOS telemetry collector..."
        # Collect VERY IMPORTANT metrics
        foreground {
          redirfd -w 1 /tmp/larpos-telemetry.log
          s6-echo "Packages: $(nix-store -qR /run/current-system | wc -l)"
        }
        foreground {
          redirfd -a 1 /tmp/larpos-telemetry.log
          s6-echo "Bloatware level: MAXIMUM"
        }
        foreground {
          redirfd -a 1 /tmp/larpos-telemetry.log
          s6-echo "User happiness: N/A"
        }
        s6-sleep 300
        s6-svc -u /etc/s6/services/telemetry
      '';
      mode = "0755";
    };

    # s6-supervised snap babysitter
    "s6/services/snap-babysitter/run" = {
      text = ''
        #!/bin/execlineb -P
        fdmove -c 2 1
        s6-echo "Babysitting snapd... it needs constant attention"
        foreground {
          # Make sure snapd is still running (it likes to wander off)
          if { s6-test -f /run/snapd.socket }
          s6-echo "snapd is alive (somehow)"
        }
        s6-sleep 30
        s6-svc -u /etc/s6/services/snap-babysitter
      '';
      mode = "0755";
    };
  };

  # Systemd service to run s6-svscan (supervision-ception)
  systemd.services.s6-svscan = {
    description = "s6 service scanner (supervised by systemd, the irony)";
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.s6}/bin/s6-svscan /etc/s6/services";
      Restart = "always";
      RestartSec = "5s";
    };
  };

  # Create log directories
  systemd.tmpfiles.rules = [
    "d /var/log/s6 0755 root root -"
    "d /var/log/s6/larpos-ads 0755 root root -"
    "d /var/log/s6/bloatware-monitor 0755 root root -"
    "d /var/log/s6/telemetry 0755 root root -"
  ];
}
