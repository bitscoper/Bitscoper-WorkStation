# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  config = {
    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.yt-dlp = {
          enable = true;
          package = (
            pkgs.yt-dlp.override {
              atomicparsleySupport = true;
              ffmpegSupport = true;
              rtmpSupport = true;
              withAlias = true;
            }
          );

          settings = {
            no-embed-thumbnail = true;
          };
        };
      }
    ];

    environment.systemPackages = with pkgs; [
      (parabolic.override {
        yt-dlp = config.home-manager.users.normal.programs.yt-dlp.package;
      })
    ];
  };
}
