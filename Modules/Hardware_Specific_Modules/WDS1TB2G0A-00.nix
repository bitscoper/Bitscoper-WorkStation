# By Abdullah As-Sadeed

# WDS1TB2G0A-00

{
  ...
}:
{
  _class = "nixos";

  config = {
    boot.supportedFilesystems.ntfs = true;

    fileSystems."/mnt/Common" = {
      device = "/dev/disk/by-uuid/AEF09857F098279B";
      fsType = "ntfs3";

      options = [
        "defaults"
        "discard"
        "dmask=0000"
        "fmask=0000"
        "noatime"
        "nocase"
        "nofail"
        "prealloc"
        "windows_names"
      ];
    };

    systemd.tmpfiles.rules = [
      "d /mnt/Common 0777 nobody nogroup -"
    ];

    customOptions.lutris.hardwareSpecificPaths.directoryOfInstalledGameFiles = "/mnt/Common/Installed_Game_Files/Common";
  };
}
