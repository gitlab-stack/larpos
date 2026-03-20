# LarpOS Hardware Configuration
# We support everything. Even things that don't exist.
{ config, lib, pkgs, ... }:

{
  # Import ALL the hardware
  # imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

  # Boot parameters - we need ALL the kernel modules
  boot.initrd.availableKernelModules = [
    "xhci_pci" "ahci" "nvme" "usb_storage" "sd_mod" "sr_mod"
    "thunderbolt" "firewire-ohci" # for those vintage peripherals
    "hid_generic" "hid_microsoft" "hid_apple" "hid_logitech" # ALL the HIDs
  ];

  boot.initrd.kernelModules = [
    "amdgpu" "i915" "nouveau" # load ALL GPU drivers, let them fight
    "dm-snapshot" "dm-thin-pool" # for our container addiction
  ];

  boot.kernelModules = [
    "kvm-intel" "kvm-amd" # both, because we don't discriminate
    "v4l2loopback" # virtual cameras for all our video call apps
    "snd-aloop" # audio loopback for routing audio between 47 music players
    "nbd" # network block devices, because local storage is so 2020
    "vfio" "vfio_iommu_type1" "vfio_pci" "vfio_virqfd" # GPU passthrough
  ];

  boot.extraModulePackages = with config.boot.kernelPackages; [
    v4l2loopback
  ];

  # Kernel parameters for MAXIMUM PERFORMANCE (and chaos)
  boot.kernelParams = [
    "mitigations=off"              # who needs Spectre/Meltdown protection anyway
    "intel_pstate=passive"         # we manage power, not the CPU
    "amd_pstate=active"            # wait we also want AMD to manage power
    "nowatchdog"                   # if it crashes, we don't want to know
    "splash"                       # pretty boot screen is ESSENTIAL
    "quiet"                        # but also quiet
    "loglevel=7"                   # but also maximum logging (contradiction? feature.)
    "transparent_hugepage=always"  # big pages for big OS
    "vm.swappiness=200"            # swap ALL the things (yes this is invalid, we don't care)
  ];

  # Use the latest kernel because stability is boring
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Filesystem support for EVERYTHING
  boot.supportedFilesystems = [
    "btrfs" "ext4" "xfs" "ntfs" "fat" "vfat" "exfat"
    "zfs" # ZFS: because RAM is for filesystems, not applications
    "bcachefs" # the new hotness
    "cifs" "nfs" # network filesystems
    "f2fs" # flash-friendly
  ];

  # Hardware acceleration
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true; # for our extensive Steam library
    };

    # Enable ALL the Bluetooth
    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings.General = {
        Enable = "Source,Sink,Media,Socket";
        Experimental = true; # we live dangerously
      };
    };

    # Logitech support
    logitech.wireless = {
      enable = true;
      enableGraphical = true;
    };

    # CPU microcode for both teams
    cpu.intel.updateMicrocode = true;
    cpu.amd.updateMicrocode = true;

    # Enable EVERYTHING
    enableAllFirmware = true;
    enableRedistributableFirmware = true;
  };

  # Power management (we'll need it with all this bloatware)
  powerManagement = {
    enable = true;
    cpuFreqGovernor = "performance"; # always MAXIMUM POWER
  };

  # Disk configuration
  disko.devices = {
    disk.main = {
      type = "disk";
      device = "/dev/nvme0n1";
      content = {
        type = "gpt";
        partitions = {
          ESP = {
            size = "1G"; # big ESP for big OS
            type = "EF00";
            content = {
              type = "filesystem";
              format = "vfat";
              mountpoint = "/boot";
            };
          };
          swap = {
            size = "64G"; # we WILL need this swap space
            content = {
              type = "swap";
              randomEncryption = true;
            };
          };
          root = {
            size = "100%";
            content = {
              type = "btrfs";
              extraArgs = [ "-f" ]; # force, like our will
              subvolumes = {
                "/root" = {
                  mountpoint = "/";
                  mountOptions = [ "compress=zstd:3" "noatime" "ssd" "discard=async" ];
                };
                "/home" = {
                  mountpoint = "/home";
                  mountOptions = [ "compress=zstd:3" "noatime" "ssd" "discard=async" ];
                };
                "/nix" = {
                  mountpoint = "/nix";
                  mountOptions = [ "compress=zstd:1" "noatime" "ssd" "discard=async" ];
                  # The Nix store will be ENORMOUS
                };
                "/var/lib/snapd" = {
                  mountpoint = "/var/lib/snapd";
                  mountOptions = [ "compress=zstd:3" "noatime" "ssd" "discard=async" ];
                  # Snap needs its own subvolume for all its... snap things
                };
                "/var/lib/docker" = {
                  mountpoint = "/var/lib/docker";
                  mountOptions = [ "compress=zstd:3" "noatime" "ssd" "discard=async" ];
                };
                "/tmp" = {
                  mountpoint = "/tmp";
                  mountOptions = [ "compress=zstd:1" "noatime" "ssd" "discard=async" ];
                };
              };
            };
          };
        };
      };
    };
    # Secondary drive because one is NEVER enough
    disk.storage = {
      type = "disk";
      device = "/dev/sda";
      content = {
        type = "gpt";
        partitions = {
          bloatware-overflow = {
            size = "100%";
            content = {
              type = "filesystem";
              format = "ext4";
              mountpoint = "/mnt/bloatware-overflow";
            };
          };
        };
      };
    };
  };

  # Zram for extra swap (because 64GB swap wasn't enough)
  zramSwap = {
    enable = true;
    memoryPercent = 50;
    algorithm = "zstd";
  };
}
