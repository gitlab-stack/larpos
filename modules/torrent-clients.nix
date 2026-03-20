# LarpOS Torrent Clients
# For downloading Linux ISOs (of course)
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    qbittorrent        # the popular one
    transmission_4-gtk # the simple one
    deluge-gtk         # the extensible one
    # rtorrent         # terminal client
    # aria2            # download manager (also supports torrents)
    fragments          # GNOME torrent client
  ];
}
