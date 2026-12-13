# By Abdullah As-Sadeed

{
  config,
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
