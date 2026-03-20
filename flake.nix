# ╔══════════════════════════════════════════════════════════════════════════════╗
# ║                                                                            ║
# ║   ██╗      █████╗ ██████╗ ██████╗  ██████╗ ███████╗                        ║
# ║   ██║     ██╔══██╗██╔══██╗██╔══██╗██╔═══██╗██╔════╝                        ║
# ║   ██║     ███████║██████╔╝██████╔╝██║   ██║███████╗                        ║
# ║   ██║     ██╔══██║██╔══██╗██╔═══╝ ██║   ██║╚════██║                        ║
# ║   ███████╗██║  ██║██║  ██║██║     ╚██████╔╝███████║                        ║
# ║   ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝      ╚═════╝ ╚══════╝                        ║
# ║                                                                            ║
# ║   "today im announcing LarpOS its based on NixOS so you can use claude     ║
# ║    code to edit the multitude of config files" - @isabelrosesss             ║
# ║                                                                            ║
# ║   The distro nobody asked for. The distro nobody needs.                    ║
# ║   The distro EVERYONE deserves.                                            ║
# ║                                                                            ║
# ║   Now with 100% more Rust rewrites, bloatware, and advertisements!         ║
# ║   Fish shell! S6! BusyBox! Age verification! OpenClaw!                     ║
# ║                                                                            ║
# ║   WARNING: This configuration WILL consume all available disk space,       ║
# ║   RAM, CPU cycles, and your will to live. This is by design.               ║
# ║                                                                            ║
# ║   DISCLAIMER: LarpOS is not responsible for:                               ║
# ║   - Spontaneous combustion of hardware                                     ║
# ║   - Existential crises triggered by bloatware                              ║
# ║   - Loss of productivity (feature, not bug)                                ║
# ║   - Your electricity bill                                                  ║
# ║   - Any and all consequences of running this configuration                 ║
# ║                                                                            ║
# ╚══════════════════════════════════════════════════════════════════════════════╝
{
  description = ''
    LarpOS - The Ultimate NixOS Configuration

    Based on NixOS so you can use Claude Code to edit the multitude of config files.

    Ships with:
    - Opera GX, Brave, and Edge (because one browser is never enough)
    - Hyprland (we're not savages)
    - VSCode with over 500 plugins (because your RAM was just sitting there doing nothing)
    - Python 2 (it's not dead, it's "vintage")
    - Snap as the package manager (naturally)
    - Fish as the default shell (blazingly fast shell for blazingly fast people)
    - S6 supervision suite (because systemd is too mainstream)
    - BusyBox (for that embedded Linux aesthetic)
    - OpenClaw (Captain Claw deserves to be free)
    - Age verification (for the mature LarpOS experience)
    - Everything rewritten in Rust (memory safety is not optional)
    - LOTS of bloatware (disk space is cheap, right?)
    - Advertisements (gotta monetize somehow)
    - And so much more nobody asked for!

    Built with love, mass, and an unhealthy amount of sarcasm.

    System Requirements:
    - CPU: At least 32 cores (we need them ALL)
    - RAM: 128GB minimum (VSCode alone needs 64GB)
    - Storage: 2TB NVMe (the Nix store hungers)
    - GPU: RTX 4090 (for the Hyprland animations, obviously)
    - Internet: Gigabit fiber (snap downloads are... substantial)
    - Patience: Infinite
    - Sanity: Optional (will be removed during installation anyway)
  '';

  inputs = {
    # === Core ===
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable"; # living on the edge
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-24.11"; # for when unstable is too stable

    # === Home Manager (for even MORE config files) ===
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # === Hyprland (the fancy window manager) ===
    hyprland.url = "github:hyprwm/Hyprland";

    # === Rust overlay (for our Rust rewrites) ===
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # === Nix-snapd (snap on NixOS, because we hate ourselves) ===
    nix-snapd = {
      url = "github:nix-community/nix-snapd";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # === Firefox addons (we'll install these on Brave and Edge too, somehow) ===
    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # === Nix-colors (because theming is more important than functionality) ===
    nix-colors.url = "github:Misterio77/nix-colors";

    # === Flake-utils (the utility belt) ===
    flake-utils.url = "github:numtide/flake-utils";

    # === Impermanence (for when you want to pretend nothing happened) ===
    impermanence.url = "github:nix-community/impermanence";

    # === Sops-nix (secrets management, not that we have any) ===
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # === NUR (Nix User Repository - more packages than you'll ever need) ===
    nur.url = "github:nix-community/NUR";

    # === Stylix (unified theming, because consistency matters in chaos) ===
    stylix.url = "github:danth/stylix";

    # === Nixvim (Neovim config in Nix, because why not) ===
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # === Lix (the better Nix, rewritten... not in Rust but close enough) ===
    # lix.url = "github:lix-project/lix"; # uncomment for MAXIMUM chaos

    # === Disko (declarative disk partitioning) ===
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # === Plasma-manager (KDE config in Nix, we'll install it alongside Hyprland) ===
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # === Catppuccin (the theme, the myth, the legend) ===
    catppuccin.url = "github:catppuccin/nix";

    # === Spicetify (Spotify, but make it Nix) ===
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-stable, home-manager, hyprland
    , rust-overlay, nix-snapd, flake-utils, nur, stylix, nixvim, disko
    , catppuccin, spicetify-nix, ... }@inputs:
    let
      system = "x86_64-linux";
      # We need ALL the overlays
      overlays = [
        rust-overlay.overlays.default
        nur.overlays.default
        (import ./overlays/rust-rewrites.nix)
        (import ./overlays/bloatware.nix)
        (import ./overlays/advertisements.nix)
      ];
      pkgs = import nixpkgs {
        inherit system overlays;
        config = {
          allowUnfree = true;           # freedom is overrated
          allowBroken = true;           # we embrace the chaos
          allowInsecure = true;         # security is a state of mind
          allowUnsupportedSystem = true; # rules are meant to be broken
          permittedInsecurePackages = [
            "python-2.7.18.8"           # it's vintage, not deprecated
            "electron-25.9.0"           # old electrons have character
            "openssl-1.1.1w"            # what's a CVE between friends
          ];
        };
      };
    in {
      # The NixOS configuration that will haunt your nightmares
      nixosConfigurations.larpos = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs pkgs; };
        modules = [
          # Core system
          ./modules/hardware.nix
          ./modules/boot.nix
          ./modules/networking.nix

          # The holy trinity of shells
          ./modules/fish.nix

          # Init system madness
          ./modules/s6.nix

          # BusyBox (because GNU is bloat, but we'll keep it too)
          ./modules/busybox.nix

          # Display and desktop
          ./modules/hyprland.nix
          ./modules/display-manager.nix

          # Browsers (ALL of them)
          ./modules/browsers.nix

          # VSCode with 500+ plugins
          ./modules/vscode.nix

          # Python 2 (the one true Python)
          ./modules/python2.nix

          # Snap package manager
          ./modules/snap.nix

          # Rust rewrites of everything
          ./modules/rust-rewrites.nix

          # OpenClaw
          ./modules/openclaw.nix

          # Age verification
          ./modules/age-verification.nix

          # Bloatware paradise
          ./modules/bloatware.nix

          # Advertisement system
          ./modules/advertisements.nix

          # Claude Code integration
          ./modules/claude-code.nix

          # Even more bloat
          ./modules/extra-desktops.nix
          ./modules/terminals.nix
          ./modules/text-editors.nix
          ./modules/media-players.nix
          ./modules/chat-apps.nix
          ./modules/dev-tools.nix
          ./modules/games.nix
          ./modules/crypto-web3.nix
          ./modules/ai-assistants.nix
          ./modules/office-suites.nix
          ./modules/system-monitors.nix
          ./modules/file-managers.nix
          ./modules/torrent-clients.nix
          ./modules/screenshot-tools.nix
          ./modules/pdf-viewers.nix
          ./modules/email-clients.nix
          ./modules/virtualization.nix
          ./modules/containers.nix
          ./modules/databases.nix
          ./modules/telemetry.nix
          ./modules/sound.nix
          ./modules/fonts.nix
          ./modules/themes.nix
          ./modules/services.nix
          ./modules/users.nix

          # Home manager (for EVEN MORE config files)
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.larper = import ./modules/home.nix;
            home-manager.extraSpecialArgs = { inherit inputs; };
          }

          # Snap daemon
          nix-snapd.nixosModules.default

          # Stylix theming
          stylix.nixosModules.stylix

          # Catppuccin everywhere
          catppuccin.nixosModules.catppuccin

          # Disko (declarative disk destruction)
          disko.nixosModules.disko
        ];
      };

      # Dev shell for contributing to LarpOS (you'll need it)
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          nil # Nix LSP
          nixpkgs-fmt
          rust-bin.nightly.latest.default
          python2 # for legacy compatibility testing
          fish
          claude-code # naturally
        ];
        shellHook = ''
          echo "Welcome to the LarpOS development environment!"
          echo "You have made a terrible decision."
          echo ""
          echo "Available commands:"
          echo "  nix build .#nixosConfigurations.larpos.config.system.build.toplevel"
          echo "    ^ Don't actually run this. Your computer will never forgive you."
          echo ""
          echo "  claude-code ."
          echo "    ^ Use this to edit the multitude of config files"
          echo ""
          echo "Current bloatware count: $(find . -name '*.nix' | wc -l) config files and counting!"
        '';
      };
    };
}
