# LarpOS Virtualization
# Run OTHER operating systems inside your bloated one
{ config, lib, pkgs, ... }:

{
  # Enable libvirt
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      ovmf.enable = true;
      swtpm.enable = true;
    };
  };

  # Enable VirtualBox too (belt and suspenders)
  virtualisation.virtualbox.host = {
    enable = true;
    enableExtensionPack = true;
  };

  environment.systemPackages = with pkgs; [
    # VM management
    virt-manager       # libvirt GUI
    virt-viewer        # VM viewer
    # gnome-boxes      # GNOME VM manager
    quickemu           # quick VM creation
    quickgui           # quickemu GUI
    qemu               # the hypervisor

    # Vagrant
    vagrant            # VM automation

    # Cloud images
    cloud-init         # cloud instance init

    # WINE (Windows on Linux)
    wineWowPackages.stable # 32+64 bit Wine
    winetricks             # Wine helper
    bottles                # Wine manager GUI
    # CrossOver              # commercial Wine (if you're fancy)
  ];

  # Add user to libvirt and vboxusers groups
  users.users.larper.extraGroups = [ "libvirtd" "vboxusers" "kvm" ];
}
