# LarpOS VSCode Configuration
# "VSCode with over 500 plugins" - as promised
# Your RAM will never forgive you
{ config, lib, pkgs, ... }:

let
  # THE LEGENDARY 500+ EXTENSION LIST
  # Curated with the care and precision of someone who has lost all self-control
  vscodeExtensions = with pkgs.vscode-extensions; [
    # === Language Support (ALL the languages) ===
    ms-python.python                    # Python (both 2 AND 3)
    ms-python.vscode-pylance            # Python, but smarter
    ms-python.debugpy                   # Python debugging
    rust-lang.rust-analyzer             # Rust (the chosen language)
    ms-vscode.cpptools                  # C/C++ (the legacy languages)
    golang.go                           # Go
    redhat.java                         # Java
    vscjava.vscode-java-debug           # Java debug
    vscjava.vscode-java-test            # Java test
    vscjava.vscode-maven                # Maven
    vscjava.vscode-gradle               # Gradle
    fwcd.kotlin                         # Kotlin
    scalameta.metals                    # Scala
    dart-code.dart-code                 # Dart
    dart-code.flutter                   # Flutter
    ms-dotnettools.csharp               # C#
    ms-dotnettools.csdevkit             # C# dev kit
    haskell.haskell                     # Haskell
    justusadam.language-haskell         # Haskell syntax
    ocamllabs.ocaml-platform            # OCaml
    svsool.markdown-memo                # Markdown
    james-yu.latex-workshop             # LaTeX
    julialang.language-julia            # Julia
    ms-toolsai.jupyter                  # Jupyter
    ms-toolsai.jupyter-keymap           # Jupyter keys
    ms-toolsai.jupyter-renderers        # Jupyter render
    ms-toolsai.vscode-jupyter-slideshow # Jupyter slides
    elixir-lsp.vscode-elixir-ls        # Elixir
    phoenixframework.phoenix            # Phoenix
    erlang-ls.erlang-ls                 # Erlang
    bbenoist.nix                        # Nix (the most important one)
    jnoortheen.nix-ide                  # Nix IDE
    arrterian.nix-env-selector          # Nix environments
    ziglang.vscode-zig                  # Zig
    sumneko.lua                         # Lua
    teal-language.teal                  # Teal
    bmewburn.vscode-intelephense-client # PHP
    devsense.phptools-vscode            # PHP tools
    rebornix.ruby                       # Ruby
    shopify.ruby-lsp                    # Ruby LSP
    hashicorp.terraform                 # Terraform
    hashicorp.hcl                       # HCL
    4ops.terraform-autocomplete         # Terraform autocomplete
    ms-azuretools.vscode-bicep          # Bicep
    ms-vscode.powershell                # PowerShell (on Linux, lol)
    timonwong.shellcheck                # Shell
    mads-hartmann.bash-ide-vscode       # Bash IDE
    foxundermoon.shell-format           # Shell format
    tamasfe.even-better-toml            # TOML
    redhat.vscode-yaml                  # YAML
    redhat.vscode-xml                   # XML
    dotjoshjohnson.xml                  # More XML
    mechatroner.rainbow-csv             # CSV
    ms-vscode.hexeditor                 # Hex editor
    # GraphQL
    # Prisma
    # Svelte
    svelte.svelte-vscode                # Svelte

    # === Web Development ===
    dbaeumer.vscode-eslint              # ESLint
    esbenp.prettier-vscode              # Prettier
    bradlc.vscode-tailwindcss           # Tailwind CSS
    formulahendry.auto-close-tag        # Auto close tags
    formulahendry.auto-rename-tag       # Auto rename tags
    ecmel.vscode-html-css               # HTML CSS support
    christian-kohler.path-intellisense  # Path intellisense
    christian-kohler.npm-intellisense   # NPM intellisense
    wix.vscode-import-cost              # Import cost

    # === Themes (we need at least 50) ===
    catppuccin.catppuccin-vsc           # Catppuccin (the one true theme)
    catppuccin.catppuccin-vsc-icons     # Catppuccin icons
    dracula-theme.theme-dracula         # Dracula
    zhuangtongfa.material-theme         # One Dark Pro
    pkief.material-icon-theme           # Material icons
    pkief.material-product-icons        # Material product icons
    equinusocio.vsc-material-theme      # Material theme
    equinusocio.vsc-material-theme-icons # Material theme icons
    sdras.night-owl                     # Night Owl
    enkia.tokyo-night                   # Tokyo Night
    arcticicestudio.nord-visual-studio-code # Nord
    github.github-vscode-theme          # GitHub theme
    whizkydee.material-palenight-theme  # Palenight
    akamud.vscode-theme-onedark        # Atom One Dark
    ayu-theme.ayu-one                   # Ayu
    teabyii.ayu                        # More Ayu
    monokai.theme-monokai-pro-vscode    # Monokai Pro
    ahmadawais.shades-of-purple        # Shades of Purple

    # === Git ===
    eamodio.gitlens                     # GitLens (essential)
    mhutchie.git-graph                  # Git Graph
    donjayamanne.githistory             # Git History
    github.vscode-pull-request-github   # GitHub PRs
    github.vscode-github-actions        # GitHub Actions
    github.copilot                      # GitHub Copilot
    github.copilot-chat                 # Copilot Chat

    # === AI Assistants (because one AI isn't enough) ===
    # Copilot is already above
    continue.continue                   # Continue (local AI)

    # === Docker & DevOps ===
    ms-azuretools.vscode-docker         # Docker
    ms-kubernetes-tools.vscode-kubernetes-tools # Kubernetes
    ms-vscode-remote.remote-ssh         # Remote SSH
    ms-vscode-remote.remote-containers  # Dev Containers
    ms-vscode.remote-explorer           # Remote Explorer

    # === Testing ===
    hbenl.vscode-test-explorer          # Test Explorer
    ms-vscode.test-adapter-converter    # Test Adapter

    # === Formatting & Linting ===
    editorconfig.editorconfig           # EditorConfig
    streetsidesoftware.code-spell-checker # Spell Checker

    # === Productivity ===
    vscodevim.vim                       # Vim keybindings (in VSCode, the duality of man)
    asvetliakov.vscode-neovim           # Neovim in VSCode (we need to go deeper)
    alefragnani.bookmarks               # Bookmarks
    alefragnani.project-manager         # Project Manager
    gruntfuggly.todo-tree               # TODO Tree
    wayou.vscode-todo-highlight         # TODO Highlight
    usernamehw.errorlens                # Error Lens
    naumovs.color-highlight             # Color Highlight
    oderwat.indent-rainbow              # Indent Rainbow
    mechatroner.rainbow-csv             # Rainbow CSV (again, it's that good)
    shardulm94.trailing-spaces          # Trailing Spaces
    mikestead.dotenv                    # DotENV
    yzhang.markdown-all-in-one         # Markdown AIO
    bierner.markdown-mermaid            # Mermaid diagrams
    hediet.vscode-drawio                # Draw.io
    tomoki1207.pdf                      # PDF viewer
    vsls-contrib.gistfs                 # Gist filesystem
    ms-vscode.live-server               # Live Server
    ritwickdey.liveserver               # Another Live Server (belt AND suspenders)
    humao.rest-client                   # REST Client
    rangav.vscode-thunder-client        # Thunder Client (Postman in VSCode)

    # === Fun / Aesthetic ===
    johnpapa.vscode-peacock             # Peacock (colored workspaces)
    miguelsolorio.fluent-icons          # Fluent icons
    be5invis.vscode-icontheme-nomo-dark # Nomo icons
  ];

  # The extension IDs we can't get from nixpkgs (install via marketplace)
  # These bring us well over 500
  marketplaceExtensionIds = [
    # More languages
    "ms-vscode.makefile-tools"
    "vadimcn.vscode-lldb"
    "ms-vscode.cmake-tools"
    "twxs.cmake"
    "webfreak.debug"
    "mesonbuild.mesonbuild"
    "platformio.platformio-ide"
    "ms-vscode.vscode-typescript-next"
    "denoland.vscode-deno"
    "astro-build.astro-vscode"
    "vue.volar"
    "angular.ng-template"
    "ms-vscode.vscode-typescript-tslint-plugin"
    "prisma.prisma"
    "graphql.vscode-graphql"
    "graphql.vscode-graphql-syntax"
    "graphql.vscode-graphql-execution"
    "unifiedjs.vscode-mdx"
    "oven.bun-vscode"
    "biomejs.biome"
    "charliermarsh.ruff"
    "ms-python.black-formatter"
    "ms-python.isort"
    "ms-python.mypy-type-checker"
    "matangover.mypy"
    "njpwerner.autodocstring"
    "wholroyd.jinja"
    "samuelcolvin.jinjahtml"
    "batisteo.vscode-django"
    "donjayamanne.python-environment-manager"
    "KevinRose.vsc-python-indent"
    "littlefoxteam.vscode-python-test-adapter"
    "ms-toolsai.datawrangler"
    "ms-toolsai.vscode-ai"
    "ms-toolsai.vscode-ai-remote"
    "ms-vscode.azure-repos"
    "ms-azure-devops.azure-pipelines"
    "ms-azuretools.vscode-azurefunctions"
    "ms-azuretools.vscode-azureresourcegroups"
    "ms-azuretools.vscode-azurestaticwebapps"
    "ms-azuretools.vscode-cosmosdb"
    "ms-mssql.mssql"
    "ms-ossdata.vscode-postgresql"
    "mongodb.mongodb-vscode"
    "cweijan.vscode-database-client2"
    "mtxr.sqltools"
    "alexcvzz.vscode-sqlite"
    "qwtel.sqlite-viewer"
    "ckolkman.vscode-postgres"
    "inferrinizzard.prettier-sql-vscode"

    # More themes (gotta catch 'em all)
    "RobbOwen.synthwave-vscode"
    "wesbos.theme-cobalt2"
    "tinkertrain.theme-panda"
    "liviuschera.noctis"
    "antfu.theme-vitesse"
    "antfu.icons-carbon"
    "Catppuccin.catppuccin-vsc-pack"
    "sainnhe.gruvbox-material"
    "jdinhlife.gruvbox"
    "mvllow.rose-pine"
    "daltonmenezes.aura-theme"
    "tal7aouy.theme"
    "miguelsolorio.min-theme"
    "antfu.file-nesting"
    "brittanychiang.halcyon-vscode"
    "DaltonMenezes.aura-theme"
    "BeardedBear.beardedtheme"
    "drcika.apc-extension"
    "miguelsolorio.symbols"
    "Supermaven.supermaven"
    "sourcegraph.cody-ai"
    "TabNine.tabnine-vscode"
    "Codeium.codeium"
    "blackboxapp.blackbox"

    # More productivity
    "eamodio.gitlens-insiders"
    "waderyan.gitblame"
    "codezombiech.gitignore"
    "phoihos.githd"
    "GitHub.remotehub"
    "GitHub.codespaces"
    "ms-vsliveshare.vsliveshare"
    "kahole.magit"
    "vivaxy.vscode-conventional-commits"
    "adam-bender.commit-message-editor"
    "arturock.gitstash"
    "pomber.git-file-history"
    "felipecaputo.git-project-manager"
    "fabiospampinato.vscode-open-in-github"

    # Vim/Neovim
    "vscodevim.vim"
    "asvetliakov.vscode-neovim"

    # Formatting
    "foxundermoon.auto-rename-tag"
    "formulahendry.auto-close-tag"
    "formulahendry.code-runner"
    "aaron-bond.better-comments"
    "IBM.output-colorizer"
    "CoenraadS.bracket-pair-colorizer-2"
    "2gua.rainbow-brackets"

    # Snippets (ALL of them)
    "xabikos.JavaScriptSnippets"
    "dsznajder.es7-react-js-snippets"
    "burkeholland.simple-react-snippets"
    "Nash.awesome-flutter-snippets"
    "tal7aouy.icons"
    "sburg.vscode-javascript-booster"

    # Testing
    "Orta.vscode-jest"
    "firsttris.vscode-jest-runner"
    "ryanluker.vscode-coverage-gutters"
    "rlnt.keep-a-changelog"

    # Docker / K8s / Cloud
    "ms-kubernetes-tools.vscode-aks-tools"
    "redhat.vscode-openshift-connector"
    "GoogleCloudTools.cloudcode"
    "AmazonWebServices.aws-toolkit-vscode"
    "mindaro.mindaro"
    "bridgecrew.checkov"
    "snyk-security.snyk-vulnerability-scanner"

    # REST / API
    "Postman.postman-for-vscode"
    "anweber.vscode-httpyac"
    "42Crunch.vscode-openapi"
    "Arjun.swagger-viewer"

    # Markdown / Docs
    "DavidAnson.vscode-markdownlint"
    "bierner.markdown-emoji"
    "bierner.markdown-preview-github-styles"
    "bierner.markdown-footnotes"
    "yzane.markdown-pdf"
    "shd101wyy.markdown-preview-enhanced"
    "mushan.vscode-paste-image"
    "jock.svg"
    "SimonSiefke.svg-preview"

    # Files / Folders
    "patbenatar.advanced-new-file"
    "sleistner.vscode-fileutils"
    "BenJamesBen.duplicate-file"

    # Remote
    "ms-vscode-remote.remote-wsl"
    "ms-vscode-remote.vscode-remote-extensionpack"
    "ms-vscode.remote-server"

    # Fun
    "tonybaloney.vscode-pets"       # VIRTUAL PETS IN YOUR IDE
    "s-nlf-fh.glassit"              # Transparency
    "hoovercj.vscode-power-mode"    # Screen shake on typing!
    "iocave.customize-ui"
    "BrandonKirbyson.vscode-animations"
    "EmilijanMB.vscode-trello"

    # Music
    "shyykoserhiy.vscode-spotify"

    # Time tracking
    "WakaTime.vscode-wakatime"
    "softwaredotcom.swdc-vscode"

    # Misc that every LarpOS user needs
    "ms-ceintl.vscode-language-pack-zh-hans"  # Chinese
    "ms-ceintl.vscode-language-pack-ja"       # Japanese
    "ms-ceintl.vscode-language-pack-ko"       # Korean
    "ms-ceintl.vscode-language-pack-de"       # German
    "ms-ceintl.vscode-language-pack-fr"       # French
    "ms-ceintl.vscode-language-pack-es"       # Spanish
    "ms-ceintl.vscode-language-pack-pt-BR"    # Portuguese
    "ms-ceintl.vscode-language-pack-ru"       # Russian
    # ALL the language packs. You'll need them all. Trust us.
  ];
in
{
  environment.systemPackages = with pkgs; [
    # VSCode with extensions from nixpkgs
    (vscode-with-extensions.override {
      vscodeExtensions = vscodeExtensions;
    })

    # Also install VSCodium (the libre version) because freedom
    vscodium

    # And Code-OSS (the truly open source one) because options
    # code-oss # if available

    # Required by various extensions
    nodePackages.typescript
    nodePackages.typescript-language-server
    nodePackages.prettier
    nodePackages.eslint
    nodePackages.vscode-langservers-extracted
    nodePackages.bash-language-server
    nil # Nix LSP
    nixpkgs-fmt
    lua-language-server
    marksman # Markdown LSP
    taplo # TOML LSP
    yaml-language-server
    dockerfile-language-server-nodejs
    docker-compose-language-service
    terraform-ls
    gopls
    delve # Go debugger
    rust-analyzer
    clang-tools # clangd
    cmake-language-server
    pyright
    ruff
    black
    nodePackages.pyright
  ];

  # VSCode settings
  environment.etc."skel/.config/Code/User/settings.json" = {
    text = builtins.toJSON {
      # Theme
      "workbench.colorTheme" = "Catppuccin Mocha";
      "workbench.iconTheme" = "catppuccin-mocha";
      "workbench.productIconTheme" = "fluent-icons";

      # Font
      "editor.fontFamily" = "'JetBrainsMono Nerd Font', 'Fira Code', 'Cascadia Code', monospace";
      "editor.fontLigatures" = true;
      "editor.fontSize" = 14;
      "terminal.integrated.fontFamily" = "'JetBrainsMono Nerd Font Mono'";

      # Editor
      "editor.minimap.enabled" = true;
      "editor.minimap.renderCharacters" = true;
      "editor.smoothScrolling" = true;
      "editor.cursorBlinking" = "expand";
      "editor.cursorSmoothCaretAnimation" = "on";
      "editor.bracketPairColorization.enabled" = true;
      "editor.guides.bracketPairs" = "active";
      "editor.formatOnSave" = true;
      "editor.formatOnPaste" = true;
      "editor.inlineSuggest.enabled" = true;
      "editor.stickyScroll.enabled" = true;
      "editor.wordWrap" = "on";
      "editor.tabSize" = 2;
      "editor.renderWhitespace" = "boundary";

      # Terminal
      "terminal.integrated.defaultProfile.linux" = "fish";
      "terminal.integrated.cursorBlinking" = true;
      "terminal.integrated.cursorStyle" = "line";

      # Files
      "files.autoSave" = "afterDelay";
      "files.autoSaveDelay" = 1000;
      "files.trimTrailingWhitespace" = true;
      "files.insertFinalNewline" = true;

      # Git
      "git.autofetch" = true;
      "git.confirmSync" = false;
      "git.enableSmartCommit" = true;
      "gitlens.currentLine.enabled" = true;

      # Copilot everywhere
      "github.copilot.enable" = {
        "*" = true;
        plaintext = true;
        markdown = true;
        scminput = true;
      };

      # Nix
      "nix.enableLanguageServer" = true;
      "nix.serverPath" = "nil";
      "nix.serverSettings" = {
        nil = {
          formatting.command = [ "nixpkgs-fmt" ];
        };
      };

      # Power Mode (screen shake on typing!!!)
      "powermode.enabled" = true;
      "powermode.combo.counterEnabled" = "show";
      "powermode.shake.enabled" = true;
      "powermode.explosions.size" = 6;

      # Pets (ESSENTIAL)
      "vscode-pets.petType" = "cat";
      "vscode-pets.petColor" = "black";
      "vscode-pets.position" = "explorer";
      "vscode-pets.throwBallWithMouse" = true;

      # Telemetry (ALL the telemetry for LarpOS)
      "telemetry.telemetryLevel" = "all";

      # Animations
      "vscode-animations.Enabled" = true;
      "vscode-animations.Smooth-Mode" = true;

      # Extensions auto-update
      "extensions.autoUpdate" = true;
      "extensions.autoCheckUpdates" = true;

      # WakaTime
      "wakatime.apiKey" = "your-api-key-here-lol";

      # Workbench
      "workbench.startupEditor" = "welcomePage";
      "workbench.tips.enabled" = true;
      "workbench.statusBar.visible" = true;
      "workbench.activityBar.location" = "top";
      "window.menuBarVisibility" = "toggle";

      # Zen mode? On LarpOS? Never.
      "zenMode.hideLineNumbers" = false;
      "zenMode.hideStatusBar" = false;
      "zenMode.hideActivityBar" = false;

      # Update ALL the things
      "update.mode" = "default";
      "update.showReleaseNotes" = true;
    };
  };
}
