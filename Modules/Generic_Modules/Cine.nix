# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    environment.systemPackages = with pkgs; [
      cine
    ];

    xdg.mime.defaultApplications = {
      "video/*" = "io.github.diegopvlk.Cine.desktop";
    };
  };
}
