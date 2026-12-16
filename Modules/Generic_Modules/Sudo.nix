# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    security = {
      sudo = {
        enable = true;
        package = (
          pkgs.sudo.override {
            withInsults = false;
          }
        );

        execWheelOnly = true;
        wheelNeedsPassword = true;

        extraConfig = ''
          Defaults pwfeedback
        '';
      };

      pam.services.sudo = {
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
