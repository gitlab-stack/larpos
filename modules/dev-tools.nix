# LarpOS Developer Tools
# Every development tool ever made (many installed twice via Snap)
{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # === API Testing ===
    postman          # GUI REST client
    insomnia         # another GUI REST client
    hoppscotch       # web-based REST client
    httpie           # CLI REST client
    xh               # Rust CLI REST client
    grpcurl          # gRPC testing
    # bloomrpc       # gRPC GUI
    websocat         # WebSocket client

    # === Database Tools ===
    dbeaver-bin      # universal database tool
    # pgadmin4       # PostgreSQL admin
    # mongodb-compass # MongoDB GUI
    usql             # universal SQL CLI
    # dbmate         # database migrations
    flyway           # more database migrations
    # liquibase      # even more database migrations
    sqlitebrowser    # SQLite GUI
    litecli          # SQLite CLI
    pgcli            # PostgreSQL CLI
    mycli            # MySQL CLI

    # === CI/CD ===
    act              # run GitHub Actions locally
    # gitlab-runner  # GitLab runner
    drone-cli        # Drone CI
    argocd           # Argo CD
    # tektoncd-cli   # Tekton

    # === Cloud CLIs ===
    awscli2          # AWS
    google-cloud-sdk # GCP
    azure-cli        # Azure
    doctl            # DigitalOcean
    flyctl           # Fly.io
    # railway-cli    # Railway
    # vercel         # Vercel
    netlify-cli      # Netlify
    heroku           # Heroku
    # render-cli     # Render

    # === Infrastructure ===
    terraform        # IaC
    # pulumi         # IaC but with real languages
    ansible          # configuration management
    # puppet         # more configuration management
    # chef           # even more configuration management
    packer           # image building
    vagrant          # VM management

    # === Observability ===
    prometheus       # metrics
    grafana          # dashboards
    # loki           # logging
    # tempo          # tracing
    jaeger           # more tracing
    # vector         # log collection (Rust!)
    mitmproxy        # HTTP debugging
    ngrok            # tunneling
    # bore           # Rust tunneling
    localtunnel      # more tunneling

    # === Security Tools ===
    nmap             # network scanner
    rustscan         # nmap but Rust
    wireshark        # packet capture
    # burpsuite      # web security
    # zap            # OWASP ZAP
    trivy            # container scanning
    # grype          # vulnerability scanner
    # semgrep        # static analysis
    # snyk           # security scanning
    sops             # secrets management
    age              # encryption
    gnupg            # GPG
    openssl          # SSL/TLS tools

    # === Documentation ===
    mdbook           # Rust documentation tool
    hugo             # static site generator
    zola             # Rust static site generator
    mkdocs           # Python documentation
    sphinx           # more Python documentation
    doxygen          # C/C++ documentation
    typst            # LaTeX alternative (Rust!)

    # === Protobuf / Serialization ===
    protobuf         # Protocol Buffers
    protoc-gen-go    # Go protobuf
    flatbuffers      # FlatBuffers
    capnproto        # Cap'n Proto
    thrift           # Apache Thrift

    # === Code Quality ===
    pre-commit       # git hooks
    commitlint       # commit message linting
    # cspell         # spell checking
    shellcheck       # shell script analysis
    hadolint         # Dockerfile linting
    # actionlint     # GitHub Actions linting
    yamllint         # YAML linting
    nodePackages.jsonlint # JSON linting
    stylua           # Lua formatting
    shfmt            # shell formatting
    taplo            # TOML formatting
    nodePackages.prettier # JS/TS/CSS/HTML formatting
  ];
}
