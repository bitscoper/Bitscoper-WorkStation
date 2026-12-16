# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    security = {
      polkit = {
        enable = true;
        package = (
          pkgs.polkit.override {
            useSystemd = true;
          }
        );
        enablePkexecWrapper = true;

        adminIdentities = [
          "unix-group:wheel"
        ];
      };

      soteria = {
        enable = true;
        package = pkgs.soteria;
      };

      pam.services.polkit-1 = {
        rootOK = false;

        unixAuth = true;
        fprintAuth = true;

        allowNullPassword = pkgs.lib.mkForce false;
        logFailures = true;
        nodelay = false;

        showMotd = true;
      };
    };
  };
}
