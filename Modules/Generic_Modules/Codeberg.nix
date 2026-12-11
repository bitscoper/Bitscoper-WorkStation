# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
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
            "${pkgs.git-credential-oauth}/bin/git-credential-oauth"
          ];
        };
      }
    ];

    environment.systemPackages = with pkgs; [
      git-credential-oauth
    ];
  };
}
