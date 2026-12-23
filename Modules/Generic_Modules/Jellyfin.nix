# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    services.jellyfin = {
      enable = true;
      package = pkgs.jellyfin;

      forceEncodingConfig = true;

      transcoding = {
        h264Crf = true;
        h265Crf = true;

        enableSubtitleExtraction = true;
        enableToneMapping = false;

        enableHardwareEncoding = true;

        hardwareEncodingCodecs = {
          av1 = true;
          hevc = true;
        };

        hardwareDecodingCodecs = {
          av1 = true;
          h264 = true;
          hevc = true;
          hevc10bit = true;
          hevcRExt10bit = true;
          hevcRExt12bit = true;
          mpeg2 = true;
          vc1 = true;
          vp8 = true;
          vp9 = true;
        };

        deleteSegments = true;

        encodingPreset = "auto";
        throttleTranscoding = false;
        threadCount = null; # Null = Automatic Detection
        maxConcurrentStreams = null; # Null = Limited by Hardware
      };

      hardwareAcceleration = {
        enable = false;
        type = "vaapi";
      };

      openFirewall = true;
    };

    systemd.services.jellyfin.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        home.activation.permitJellyfin = ''
          set -euo pipefail

          ${pkgs.lib.getExe' pkgs.acl "setfacl"} --modify user:jellyfin:--x $HOME
        '';
      }
    ];

    users.users."${config.customOptions.usernameOfTheNormalUser}".extraGroups = [
      "jellyfin"
    ];
  };
}
