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

        programs = {
          ssh.settings."Host gitlab.com" = {
            hostname = "gitlab.com";
            user = "git";
          };

          git.settings."credential \"https://gitlab.com\"".helper = [
            ""
            "!${pkgs.lib.getExe pkgs.glab} auth git-credential"
          ];
        };
      }
    ];

    environment.systemPackages = with pkgs; [
      glab
    ];
  };
}
