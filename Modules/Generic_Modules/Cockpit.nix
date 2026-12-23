# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    services.cockpit = {
      enable = true;
      package = (
        pkgs.cockpit.override {
          withBranding = true;
        }
      );
      plugins = with pkgs; [
        cockpit-files
      ];

      port = 9090;
      allowed-origins = [
        "*"
      ];

      showBanner = true;

      settings.WebService = {
        AllowUnencrypted = false;

        LoginTo = true;
        AllowMultiHost = true;
      };

      openFirewall = true;
    };

    security.pam.services.cockpit = {
      rootOK = false;

      unixAuth = true;
      fprintAuth = false;

      allowNullPassword = pkgs.lib.mkForce false;
      logFailures = true;
      nodelay = false;

      enableGnomeKeyring = config.services.gnome.gnome-keyring.enable;

      gnupg = {
        enable =
          config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".programs.gpg.enable;
        storeOnly = false;
        noAutostart = false;
      };

      showMotd = true;
    };

    systemd.tmpfiles.rules = [
      "d /etc/cockpit/ws-certs.d 0755 root root -"
      "L+ /etc/cockpit/ws-certs.d/99-custom.cert - - - - ${config.customOptions.pathsOfTlsCertificateFiles.certificate}"
      "L+ /etc/cockpit/ws-certs.d/99-custom.key - - - - ${config.customOptions.pathsOfTlsCertificateFiles.privateKey}"
    ];

    systemd.sockets.cockpit.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
  };
}
