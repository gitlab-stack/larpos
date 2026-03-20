# LarpOS PDF Viewers
# 5 ways to read documents you'll never read
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    evince             # GNOME
    kdePackages.okular # KDE
    zathura            # minimal vim-like
    mupdf              # lightweight
    xournalpp          # annotation
    sioyek             # research-focused
    calibre            # ebook manager (reads PDFs too)
  ];
}
