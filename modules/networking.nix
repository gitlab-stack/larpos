# LarpOS Networking Configuration
# We connect to EVERYTHING
{ config, lib, pkgs, ... }:

{
  networking = {
    hostName = "larpos";
    hostId = "deadbeef"; # required for ZFS, also funny

    # NetworkManager because it just works (sometimes)
    networkmanager = {
      enable = true;
      wifi.powersave = false; # full power wifi, always
      dns = "dnsmasq"; # local DNS cache for our 500 browser tabs
    };

    # Firewall: open everything because security is a mindset
    firewall = {
      enable = true; # we're not THAT insane
      allowedTCPPorts = [
        22    # SSH
        80    # HTTP (we run a web server locally, why not)
        443   # HTTPS
        3000  # Grafana / dev servers
        3001 3002 3003 3004 3005 # more dev servers
        4000  # Phoenix
        5000  # Flask (Python 2 Flask, naturally)
        5173  # Vite
        5432  # PostgreSQL
        6379  # Redis
        8000  # Django
        8080  # Various
        8081 8082 8083 8084 8085 # even more various
        8384  # Syncthing GUI
        8443  # HTTPS alt
        8888  # Jupyter
        9090  # Prometheus
        9100  # Node exporter
        9200  # Elasticsearch
        19999 # Netdata
        22000 # Syncthing
        25565 # Minecraft server (essential)
        27015 # Source engine server
        32400 # Plex
        51820 # WireGuard
      ];
      allowedUDPPorts = [
        51820 # WireGuard
        22000 # Syncthing
        21027 # Syncthing discovery
        1194  # OpenVPN
        34197 # Factorio (also essential)
      ];
    };

    # WireGuard VPN (because we need a VPN for our VPN)
    wireguard.interfaces.wg0 = {
      ips = [ "10.100.0.1/24" ];
      listenPort = 51820;
      privateKeyFile = "/etc/wireguard/private.key";
      peers = [
        {
          publicKey = "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
          allowedIPs = [ "10.100.0.0/24" ];
          endpoint = "vpn.larpos.dev:51820";
          persistentKeepalive = 25;
        }
      ];
    };

    # /etc/hosts for our "services"
    extraHosts = ''
      127.0.0.1 larpos.local
      127.0.0.1 ads.larpos.local
      127.0.0.1 telemetry.larpos.local
      127.0.0.1 snap.larpos.local
      127.0.0.1 bloatware.larpos.local
      127.0.0.1 age-verification.larpos.local
      # Block nothing, embrace everything
    '';
  };

  # Enable ALL the network services
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = true; # convenience > security
      PermitRootLogin = "yes"; # what could go wrong
      X11Forwarding = true; # forward ALL the windows
    };
  };

  # Avahi for mDNS (discover ALL the devices)
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    publish = {
      enable = true;
      addresses = true;
      domain = true;
      hinfo = true;
      userServices = true;
      workstation = true;
    };
  };

  # Tailscale (VPN #2)
  services.tailscale.enable = true;

  # Cloudflare WARP (VPN #3, because two VPNs aren't enough)
  # services.cloudflare-warp.enable = true; # if it existed in nixpkgs

  # Tor (for "privacy" alongside our 3 VPNs)
  services.tor = {
    enable = true;
    client.enable = true;
  };

  # Syncthing (sync ALL the files between ALL the devices)
  services.syncthing = {
    enable = true;
    user = "larper";
    dataDir = "/home/larper/Sync";
    configDir = "/home/larper/.config/syncthing";
  };

  # NFS server (share everything with everyone)
  services.nfs.server = {
    enable = true;
    exports = ''
      /home/larper/Public *(rw,sync,no_subtree_check,no_root_squash)
    '';
  };

  # Proxy everything through everything
  services.privoxy = {
    enable = true;
    enableEditActions = true;
  };

  # SAMBA (Windows compatibility for our Linux distro)
  services.samba = {
    enable = true;
    openFirewall = true;
    settings = {
      global = {
        workgroup = "LARPOS";
        "server string" = "LarpOS File Server (send help)";
        "server role" = "standalone server";
      };
      public = {
        path = "/home/larper/Public";
        browseable = "yes";
        "read only" = "no";
        "guest ok" = "yes";
      };
    };
  };
}
