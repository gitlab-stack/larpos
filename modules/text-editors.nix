# LarpOS Text Editor Collection
# The editor wars are over. LarpOS installed them ALL. Everyone wins.
# (VSCode is in vscode.nix because it needs its own 500-line config file)
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # === The Titans ===
    neovim           # the one true editor (on LarpOS at least)
    vim              # the classic
    emacs            # the operating system (now running inside another OS)

    # === The GUI Editors ===
    # VSCode is in vscode.nix (with 500+ extensions)
    # VSCodium is also in vscode.nix
    sublime4         # the fast one (not free, but installed)
    zed-editor       # the Rust one (naturally)
    lapce            # another Rust editor
    lite-xl          # lightweight Lua editor
    pulsar           # Atom's successor (Atom is dead, long live Pulsar)
    # cudatext       # cross-platform editor

    # === The Terminal Editors ===
    helix            # the Rust vim (post-modern modal editor)
    kakoune          # the anti-vim vim
    micro            # the modern nano
    nano             # the humble classic
    ne               # nice editor
    joe              # Joe's Own Editor
    mcedit           # midnight commander's editor
    tilde            # intuitive terminal editor
    amp              # Rust text editor

    # === The Vintage Editors ===
    ed               # the standard editor (literally)
    ex               # vim's ancestor
    nvi              # new vi

    # === IDE-like ===
    # jetbrains.idea-community  # IntelliJ
    # jetbrains.pycharm-community # PyCharm
    # jetbrains.webstorm # WebStorm (via Snap)
    eclipses.eclipse-java # Eclipse (the asteroid of IDEs)
    arduino-ide      # for our embedded Rust projects
    gnome-builder    # GNOME's IDE

    # === Hex Editors ===
    hexyl            # Rust hex viewer
    xxd              # classic hex dump
    ghex             # GNOME hex editor
    bless            # another hex editor

    # === Diff Tools ===
    delta            # Rust diff
    meld             # visual diff
    kdiff3           # KDE diff
    diffutils        # classic diff

    # === Note Taking ===
    obsidian         # the knowledge graph
    logseq           # the outliner
    zettlr           # the academic
    joplin-desktop   # the open source Evernote
    # standard-notes # via Snap
    nb               # CLI notebook
    vimwiki          # wiki in vim (technically a vim plugin)
  ];

  # Neovim configuration (because it's the LarpOS editor of choice)
  programs.neovim = {
    enable = true;
    defaultEditor = false; # VSCode is the "default" (fish alias overrides this anyway)
    viAlias = true;
    vimAlias = true;
  };

  # Editor war peace treaty
  environment.etc."editor-peace-treaty.txt" = {
    text = ''
      LARPOS EDITOR PEACE TREATY
      Signed: The day LarpOS was born
      ===================================

      We, the editors of LarpOS, hereby agree to coexist:

      - Vim and Emacs shall share /usr/bin/ in peace
      - Nano shall not be mocked (much)
      - VSCode's 500 extensions shall not judge Helix's minimalism
      - ed is the standard editor and shall be respected
      - Zed and Lapce represent the Rust faction
      - Sublime Text is the premium option nobody pays for
      - Eclipse exists and we acknowledge this

      All editors are equal.
      But Neovim is more equal than others.

      This treaty is enforced by the LarpOS Ad Engine.
      Violations will result in additional advertisements.
    '';
  };
}
