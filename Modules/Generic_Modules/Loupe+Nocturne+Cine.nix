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
      loupe
      nocturne
    ];

    xdg.mime.defaultApplications = {
      "image/*" = "org.gnome.Loupe.desktop";

      "audio/*" = "com.jeffser.Nocturne.desktop";

      "video/*" = "io.github.diegopvlk.Cine.desktop";
    };
  };
}
