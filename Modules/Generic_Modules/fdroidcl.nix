# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    environment.systemPackages = with pkgs; [
      fdroidcl
    ];

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        xdg.configFile."fdroidcl/config.toml" = {
          enable = true;
          force = true;

          text = ''
            setups = []

            [[repos]]
            id = 'F-Droid'
            url = 'https://f-droid.org/repo'
            enabled = true

            [[repos]]
            id = 'F-Droid_Archive'
            url = 'https://f-droid.org/archive'
            enabled = true

            [[repos]]
            id = 'IzzyOnDroid'
            url = 'https://apt.izzysoft.de/fdroid/repo'
            enabled = true

            [[repos]]
            id = 'Guardian_Project'
            url = 'https://guardianproject.info/fdroid/repo'
            enabled = true

            [[repos]]
            id = 'Guardian_Project_Archive'
            url = 'https://guardianproject.info/fdroid/archive'
            enabled = true
          '';

          target = "fdroidcl/config.toml";
          executable = false;
        };
      }
    ];
  };
}
