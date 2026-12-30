# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    boot.extraModulePackages = with config.boot.kernelPackages; [
      # openafs # FIXME: Build Failure
      # zfs_unstable # BUG: Marked as Broken
      apfs
      bcachefs
    ];

    networking.hostId = builtins.substring 0 8 (builtins.hashString "sha256" config.networking.fqdn);

    security.pam.mount = {
      enable = true;

      createMountPoints = true;
      removeCreatedMountPoints = true;
    };

    services = {
      cockpit.plugins = with pkgs; [
        cockpit-zfs
      ];

      fstrim.enable = false; # Will be Done Manually Instead
    };

    environment.systemPackages = with pkgs; [
      # reiser4progs # BUG: Marked as Broken
      apfsprogs
      bcachefs-tools
      btrfs-assistant
      btrfs-heatmap
      btrfs-progs
      compsize
      cramfsprogs
      cramfsswap
      cryptsetup
      dduper
      dosfstools
      e2fsprogs
      e2tools
      erofs-utils
      exfatprogs
      f2fs-tools
      genromfs
      gfs2-utils
      gsmartcontrol
      hfsprogs
      hfsutils
      jfsutils
      lvm2
      mtools
      nilfs-utils
      ntfs2btrfs
      ntfs3g
      openafs
      parted
      smartmontools
      udftools
      xfs-undelete
      xfsdump
      xfsprogs
      xfstests
      zfs

      (pkgs.lib.lowPrio ntfsprogs-plus)
    ];

    programs.partition-manager = {
      enable = true;
      package = pkgs.kdePackages.partitionmanager;
    };
  };
}
