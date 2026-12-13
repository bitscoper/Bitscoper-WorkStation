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
          ssh.settings."Host codeberg.org" = {
            hostname = "codeberg.org";
            user = "git";
          };

          git.settings."credential \"https://codeberg.org\"".helper = [
            ""
            (pkgs.lib.getExe pkgs.git-credential-oauth)
          ];
        };
      }
    ];

    environment.systemPackages = with pkgs; [
      git-credential-oauth
    ];
  };
}
