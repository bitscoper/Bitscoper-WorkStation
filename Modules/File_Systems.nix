# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  config = {
    boot = {
      extraModulePackages = with config.boot.kernelPackages; [
        # openafs # FIXME: Build Failure
        # zfs_unstable # BUG: Marked as Broken
        apfs
        bcachefs
      ];
    };

    services.fstrim.enable = false; # Will be Done Manually Instead

    environment.systemPackages = with pkgs; [
      # reiser4progs # BUG: Marked as Broken
      apfsprogs
      bcachefs-tools
      btrfs-assistant
      btrfs-heatmap
      btrfs-progs
      cramfsprogs
      cramfsswap
      cryptsetup
      dosfstools
      e2fsprogs
      e2tools
      erofs-utils
      exfatprogs
      f2fs-tools
      genromfs
      gfs2-utils
      hfsprogs
      hfsutils
      jfsutils
      nilfs-utils
      ntfs2btrfs
      ntfs3g
      openafs
      udftools
      xfs-undelete
      xfsdump
      xfsprogs
      xfstests
      zfs

      (pkgs.lib.lowPrio ntfsprogs-plus)
    ];
  };
}
