# By Abdullah As-Sadeed

# SDDPNQD-512G-1102

{
  ...
}:
let
  uuidOfBootPartition = "B0AC-040A";
  uuidOfRootPartition = "a5af0c70-392b-4dc5-9111-0f4b2864a698";
  uuidOfSwapPartition = "bb7b9c97-627f-420e-9388-5d047601b984";
in
{
  _class = "nixos";

  config = {
    boot = {
      initrd.luks.devices = {
        "luks-${uuidOfRootPartition}" = {
          device = "/dev/disk/by-uuid/${uuidOfRootPartition}";

          allowDiscards = true;
          bypassWorkqueues = true;
        };

        "luks-${uuidOfSwapPartition}" = {
          device = "/dev/disk/by-uuid/${uuidOfSwapPartition}";

          allowDiscards = true;
          bypassWorkqueues = true;
        };
      };

      resumeDevice = "/dev/mapper/luks-${uuidOfSwapPartition}";

      supportedFilesystems = {
        btrfs = true;
        vfat = true;
      };

      loader.efi.efiSysMountPoint = "/boot";

      tmp.cleanOnBoot = true;
    };

    swapDevices = [
      {
        device = "/dev/mapper/luks-${uuidOfSwapPartition}";

        priority = 0; # Lowest

        discardPolicy = "both";
      }
    ];

    fileSystems = {
      "/boot" = {
        device = "/dev/disk/by-uuid/${uuidOfBootPartition}";
        fsType = "vfat";

        options = [
          "fmask=0077"
          "dmask=0077"
        ];
      };

      "/" = {
        device = "/dev/mapper/luks-${uuidOfRootPartition}";
        fsType = "btrfs";

        options = [
          "compress=zstd:1"
          "defaults"
          "discard=async"
          "noatime"
          "space_cache=v2"
          "ssd"
        ];
      };

      "/nix" = {
        device = "/dev/mapper/luks-${uuidOfRootPartition}";
        fsType = "btrfs";

        options = [
          "subvol=nix"

          "compress=zstd:1"
          "defaults"
          "discard=async"
          "noatime"
          "space_cache=v2"
          "ssd"
        ];
      };

      "/home" = {
        device = "/dev/mapper/luks-${uuidOfRootPartition}";
        fsType = "btrfs";

        options = [
          "subvol=home"

          "compress=zstd:1"
          "defaults"
          "discard=async"
          "noatime"
          "space_cache=v2"
          "ssd"
        ];
      };
    };

    services.btrfs.autoScrub.enable = false; # Will be Done Manually Instead

    environment.sessionVariables = {
      STEAM_COMPAT_MOUNTS = "/tmp:/run/current-system/sw/share/nix-ld/lib/";

      MESA_SHADER_CACHE_DIR = "/tmp/";
      __GL_SHADER_DISK_CACHE_PATH = "/tmp/";
    };
  };
}
