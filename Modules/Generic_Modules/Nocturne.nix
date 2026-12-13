# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    environment.systemPackages = with pkgs; [
      nocturne
    ];

    xdg.mime.defaultApplications = {
      "audio/*" = "com.jeffser.Nocturne.desktop";
    };
  };
}
