# LarpOS Container Runtime Collection
# Why have ONE container runtime when you can have ALL of them?
{ config, lib, pkgs, ... }:

{
  # Docker
  virtualisation.docker = {
    enable = true;
    enableOnBoot = true;
    autoPrune.enable = true;
    rootless.enable = true;
  };

  # Podman (because Docker is too mainstream)
  virtualisation.podman = {
    enable = true;
    dockerCompat = false; # we have REAL Docker too
    defaultNetwork.settings.dns_enabled = true;
  };

  # Containerd
  virtualisation.containerd.enable = true;

  environment.systemPackages = with pkgs; [
    # === Container Tools ===
    docker-compose     # Docker Compose
    docker-buildx      # Docker BuildKit
    podman-compose     # Podman Compose
    buildah            # OCI image builder
    skopeo             # container image tool
    dive               # Docker image explorer
    ctop               # container top
    lazydocker         # Docker TUI
    # dockstation      # Docker GUI

    # === Kubernetes (because of course) ===
    kubectl            # the CLI
    kubernetes-helm    # Helm charts
    helmfile           # Helm file
    kustomize          # Kubernetes customization
    k9s                # Kubernetes TUI
    lens               # Kubernetes IDE
    minikube           # local Kubernetes
    kind               # Kubernetes in Docker
    k3s                # lightweight Kubernetes
    # kubectx          # context/namespace switcher
    stern              # multi-pod log tailing
    kubeval            # manifest validation
    kube-score         # security scoring
    argocd             # GitOps

    # === Container Security ===
    trivy              # vulnerability scanner
    # grype            # another vulnerability scanner
    # syft             # SBOM generator

    # === Nix Containers (Nix-ception) ===
    # nixos-container management is built-in

    # === Other Container Runtimes ===
    # crun             # OCI runtime in C
    # youki            # OCI runtime in Rust (!!!!)
    # gvisor           # sandboxed containers
    # firecracker      # microVMs
    # kata-containers  # VM-based containers
  ];

  # Add user to docker group
  users.users.larper.extraGroups = [ "docker" "podman" ];
}
