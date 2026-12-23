# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.eza = {
          enable = true;
          package = (
            pkgs.eza.override {
              exaAlias = true;
              gitSupport = true;
            }
          );

          enableBashIntegration = true;

          git = config.programs.git.enable;

          extraOptions = [
            "--binary"
            "--blocksize"
            "--git-repos"
            "--git"
            "--group-directories-first"
            "--group"
            "--inode"
            "--links"
            "--long"
            "--mounts"
            "--no-time"
            "--sort=name"
            "--total-size"
          ];
        };

        catppuccin.eza = {
          enable =
            config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".programs.eza.enable;

          flavor = config.catppuccin.flavor;
          accent = config.catppuccin.accent;
        };
      }
    ];
  };
}
