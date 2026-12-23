# By Abdullah As-Sadeed

# TWSSD256TW300

{
  ...
}:
{
  _class = "nixos";

  config = {
    boot = {
      supportedFilesystems = {
        btrfs = true;
        vfat = true;
      };

      tmp.cleanOnBoot = true;
    };

    services.btrfs.autoScrub.enable = false; # Will be Done Manually Instead

    fileSystems = {
      "/boot" = {
        device = "/dev/disk/by-uuid/7AA1-C178";
        fsType = "vfat";

        options = [
          "fmask=0077"
          "dmask=0077"
        ];
      };

      "/" = {
        device = "/dev/mapper/luks-153909f7-efb4-4420-88c7-d41e00e6273a";
        fsType = "btrfs";

        options = [
          # "compress=zstd:1" # TODO: Set
          "defaults"
          "discard=async"
          "noatime"
          "space_cache=v2"
          "ssd"
        ];
      };

      "/nix" = {
        device = "/dev/mapper/luks-153909f7-efb4-4420-88c7-d41e00e6273a";
        fsType = "btrfs";

        options = [
          "subvol=nix"

          # "compress=zstd:1" # TODO: Set
          "defaults"
          "discard=async"
          "noatime"
          "space_cache=v2"
          "ssd"
        ];
      };

      "/home" = {
        device = "/dev/mapper/luks-153909f7-efb4-4420-88c7-d41e00e6273a";
        fsType = "btrfs";

        options = [
          "subvol=home"

          # "compress=zstd:1" # TODO: Set
          "defaults"
          "discard=async"
          "noatime"
          "space_cache=v2"
          "ssd"
        ];
      };
    };

    swapDevices = [
      {
        device = "/dev/mapper/luks-207fb506-2b3f-4665-a667-9e37d3c71475";

        discardPolicy = "both";
      }
    ];

    boot = {
      initrd.luks.devices = {
        "luks-153909f7-efb4-4420-88c7-d41e00e6273a" = {
          device = "/dev/disk/by-uuid/153909f7-efb4-4420-88c7-d41e00e6273a";

          allowDiscards = true;
          bypassWorkqueues = true;
        };

        "luks-207fb506-2b3f-4665-a667-9e37d3c71475" = {
          device = "/dev/disk/by-uuid/207fb506-2b3f-4665-a667-9e37d3c71475";

          allowDiscards = true;
          bypassWorkqueues = true;
        };
      };

      resumeDevice = "/dev/mapper/luks-207fb506-2b3f-4665-a667-9e37d3c71475";
    };

    environment.sessionVariables = {
      STEAM_COMPAT_MOUNTS = "/tmp:/run/current-system/sw/share/nix-ld/lib/";

      MESA_SHADER_CACHE_DIR = "/tmp/";
      __GL_SHADER_DISK_CACHE_PATH = "/tmp/";
    };
  };
}
