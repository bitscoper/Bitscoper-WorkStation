# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    programs.git = {
      enable = true;
      package = (
        pkgs.gitFull.override {
          guiSupport = true;
          sendEmailSupport = true;
          svnSupport = true;
          withLibsecret = true;
          withManual = true;
          withpcre2 = true;
          withSsh =
            config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".programs.ssh.enable;
        }
      );

      lfs = {
        enable = true;
        package = pkgs.git-lfs;

        enablePureSSHTransfer =
          config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".programs.ssh.enable;
      };

      prompt.enable = true;
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.git = {
          enable = config.programs.git.enable;
          package = config.programs.git.package;

          lfs = {
            enable = config.programs.git.lfs.enable;
            package = config.programs.git.lfs.package;

            skipSmudge = false;
          };

          signing = {
            signByDefault = true;
            format = "openpgp";
            signer = pkgs.lib.getExe config.programs.gnupg.package;
          };

          settings.init.defaultBranch = "main";
        };
      }
    ];

    environment.systemPackages = with pkgs; [
      git-big-picture
      git-filter-repo
      git-open
      git-repo
      gitlogue
      gource
      ugit
    ];
  };
}
