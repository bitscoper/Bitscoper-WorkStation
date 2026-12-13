# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    programs.fuse = {
      enable = true;

      userAllowOther = true;
    };

    services.envfs = {
      enable = true;
      package = pkgs.envfs;
    };

    security.pam.mount.additionalSearchPaths = with pkgs; [
      bindfs
    ];

    environment.systemPackages =
      with pkgs;
      [
        apfs-fuse
        archivemount
        btfs
        chunkfs
        davfs2
        dislocker
        disorderfs
        fuse-overlayfs
        fuse3
        go-mtpfs
        gphoto2fs
        httpdirfs
        mergerfs
        mp3fs
        squashfuse
        sshfs-fuse
      ]
      ++ [
        config.services.envfs.package
      ]
      ++ config.security.pam.mount.additionalSearchPaths;
  };
}
