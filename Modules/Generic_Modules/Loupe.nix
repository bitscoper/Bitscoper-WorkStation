# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    environment.systemPackages = with pkgs; [
      loupe
    ];

    xdg.mime.defaultApplications = {
      "image/*" = "org.gnome.Loupe.desktop";
    };
  };
}
