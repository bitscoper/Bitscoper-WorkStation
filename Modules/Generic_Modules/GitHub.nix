# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.ssh.settings."Host github.com" = {
          hostname = "github.com";
          user = "git";
        };

        programs.gh = {
          enable = true;
          package = pkgs.gh;

          gitCredentialHelper = {
            enable = true;

            hosts = [
              "https://github.com"
              "https://gist.github.com"
            ];
          };

          settings.prompt = "enabled";
        };
      }
    ];

    environment.systemPackages = with pkgs; [
      act
      actionlint
      cloneit
      codeowners
      gh-contribs
      gh-skyline
      gh2md
      ghatm
      ghrepo-stats
      github-backup
      github-changelog-generator
      github-distributed-owners
      zizmor
    ];
  };
}
