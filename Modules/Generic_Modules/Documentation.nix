# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    documentation = {
      enable = true;
      dev.enable = true;

      man = {
        enable = true;

        man-db = {
          enable = true;
          package = pkgs.man-db;
        };

        cache = {
          enable = true;
          generateAtRuntime = true;
        };
      };

      info.enable = true;

      doc.enable = true;

      nixos = {
        enable = true;

        includeAllModules = true;
        checkRedirects = true;

        options.warningsAreErrors = false;
      };
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs = {
          man = {
            enable = config.documentation.man.enable;
            man-db.enable = config.documentation.man.man-db.enable;
            package = config.documentation.man.man-db.package;

            generateCaches = config.documentation.man.cache.enable;
          };

          info = {
            enable = config.documentation.info.enable;
            package = pkgs.texinfoInteractive;
          };
        };

        manual = {
          manpages.enable = true;
          html.enable = true;
          json.enable = false;
        };
      }
    ];
  };
}
