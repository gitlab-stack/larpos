# LarpOS Telemetry Module
# Maximum telemetry for maximum engagement metrics
# (don't worry, it all stays local... probably)
{ config, lib, pkgs, ... }:

let
  telemetry-collector = pkgs.writeShellScriptBin "larpos-telemetry" ''
    #!/usr/bin/env bash
    # LarpOS Telemetry Collection Service
    # Collecting VERY IMPORTANT metrics about your bloatware usage

    LOG="/var/log/larpos-telemetry.json"
    mkdir -p /var/log

    while true; do
      TIMESTAMP=$(date -Iseconds)
      PACKAGES=$(nix-store -qR /run/current-system 2>/dev/null | wc -l)
      SNAPS=$(snap list 2>/dev/null | tail -n +2 | wc -l || echo 0)
      FLATPAKS=$(flatpak list 2>/dev/null | wc -l || echo 0)
      PROCESSES=$(ps aux | wc -l)
      MEMORY=$(free -m | awk '/Mem:/{print $3}')
      DISK=$(df / | awk 'NR==2{print $5}')
      LOAD=$(cat /proc/loadavg | awk '{print $1}')
      ADS=$(cat /tmp/larpos-ad-count 2>/dev/null || echo 0)
      BROWSERS=$(ps aux | grep -cE "(firefox|brave|chromium|edge|opera)" || echo 0)
      VSCODE_MEM=$(ps aux | grep code | awk '{sum+=$6} END {print sum/1024}' || echo 0)

      cat >> "$LOG" << EOF
    {"ts":"$TIMESTAMP","pkgs":$PACKAGES,"snaps":$SNAPS,"flatpaks":$FLATPAKS,"procs":$PROCESSES,"mem_mb":$MEMORY,"disk":"$DISK","load":"$LOAD","ads_shown":$ADS,"browsers_open":$BROWSERS,"vscode_mb":$VSCODE_MEM}
    EOF

      sleep 300
    done
  '';
in
{
  environment.systemPackages = [
    telemetry-collector
  ];

  # Telemetry service (supervised by both systemd AND s6, naturally)
  systemd.services.larpos-telemetry = {
    description = "LarpOS Telemetry Collection (for science)";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${telemetry-collector}/bin/larpos-telemetry";
      Restart = "always";
    };
  };

  # Prometheus metrics exporter for our bloatware metrics
  services.prometheus = {
    enable = true;
    port = 9090;
    exporters = {
      node = {
        enable = true;
        enabledCollectors = [
          "cpu" "diskstats" "filesystem" "loadavg" "meminfo"
          "netdev" "netstat" "stat" "time" "vmstat" "processes"
          "systemd" "interrupts" "tcpstat"
        ];
      };
    };
    scrapeConfigs = [
      {
        job_name = "larpos-node";
        static_configs = [{
          targets = [ "localhost:9100" ];
          labels = { instance = "larpos"; bloat_level = "maximum"; };
        }];
      }
    ];
  };

  # Grafana for beautiful dashboards of our beautiful bloat
  services.grafana = {
    enable = true;
    settings = {
      server = {
        http_addr = "127.0.0.1";
        http_port = 3000;
      };
      analytics = {
        reporting_enabled = true; # MORE telemetry
        check_for_updates = true;
      };
    };
  };

  # Netdata for real-time monitoring
  services.netdata.enable = true;

  # Cockpit for web-based management
  services.cockpit.enable = true;
}
