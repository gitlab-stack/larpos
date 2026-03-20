# LarpOS Office Suites
# Install EVERY office suite because documents are important
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # === Office Suites (ALL of them) ===
    libreoffice-qt6   # LibreOffice (the standard)
    onlyoffice-bin     # OnlyOffice (the alternative)
    # calligra         # KDE office suite
    # gnumeric         # GNOME spreadsheet
    # abiword          # lightweight word processor
    # wps-office       # WPS Office

    # === PDF ===
    evince             # GNOME PDF viewer
    kdePackages.okular # KDE PDF viewer
    zathura            # minimal PDF viewer
    mupdf              # lightweight PDF viewer
    xournalpp          # PDF annotation
    # pdfarranger      # PDF page manipulation
    poppler_utils      # PDF utilities
    ghostscript        # PostScript/PDF

    # === Markdown/Writing ===
    typora             # Markdown editor
    marktext           # open source Markdown editor
    apostrophe         # GNOME Markdown editor

    # === Diagrams ===
    drawio             # draw.io
    dia                # GNOME diagrams
    # pencil           # prototyping
    plantuml           # UML diagrams
    d2                 # modern diagram language
    graphviz           # graph visualization
    mermaid-cli        # Mermaid diagrams

    # === LaTeX ===
    texliveFull        # ALL of TeX Live (6GB of academic bloat)
    texstudio          # LaTeX editor
    # texmaker         # another LaTeX editor

    # === Presentations ===
    # sent             # suckless presentation tool
    presenterm         # terminal presentations (Rust!)
  ];
}
