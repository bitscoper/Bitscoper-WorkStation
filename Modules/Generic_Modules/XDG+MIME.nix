# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    xdg = {
      menus.enable = true;
      icons.enable = true;
      sounds.enable = true;

      autostart.enable = true;

      portal = {
        enable = true;

        xdgOpenUsePortal = true;
      };

      terminal-exec = {
        enable = true;
        package = pkgs.xdg-terminal-exec;
      };

      mime = {
        enable = true;

        addedAssociations = config.xdg.mime.defaultApplications;
      };
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        xdg = {
          userDirs = {
            createDirectories = true;
            setSessionVariables = true;
          };

          portal = {
            enable = config.xdg.portal.enable;

            xdgOpenUsePortal = config.xdg.portal.xdgOpenUsePortal;
          };

          mime.enable = true;
          mimeApps = {
            enable = true;

            associations = {
              added = config.xdg.mime.addedAssociations;
              removed = config.xdg.mime.removedAssociations;
            };
            defaultApplications = config.xdg.mime.defaultApplications;
          };
          configFile."mimeapps.list".force = true;
        };

        home.preferXdgDirectories = true;
      }
    ];

    programs.hyprland.portalPackage = pkgs.xdg-desktop-portal-hyprland;

    environment.systemPackages = with pkgs; [
      door-knocker
      file
      fileinfo
      mailcap
      selectdefaultapplication
      xdg-user-dirs
      xdg-user-dirs-gtk
      xdg-utils
    ];
  };
}
