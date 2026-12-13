# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    hardware.gpgSmartcards.enable = true;

    services.pcscd.enable = config.hardware.gpgSmartcards.enable;

    programs.gnupg = {
      package = (
        pkgs.gnupg1compat.override {
          gnupg = (
            pkgs.gnupg.override {
              enableMinimal = false;
              guiSupport = true;
              withPcsc = config.hardware.gpgSmartcards.enable;
              withTpm2Tss = true;
            }
          );
        }
      );

      dirmngr.enable = true;

      agent = {
        enable = true;

        enableExtraSocket = true;
        enableBrowserSocket = true;

        enableSSHSupport = true;

        pinentryPackage = (
          pkgs.pinentry-qt.override {
            withLibsecret = true;
          }
        );
      };
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.gpg = {
          enable = true;
          package = config.programs.gnupg.package;

          mutableKeys = true;
          mutableTrust = false;

          settings.no-comments = false;

          scdaemonSettings.disable-ccid = config.hardware.gpgSmartcards.enable;

          dirmngrSettings = {
            allow-version-check = true;
            keyserver = "hkps://keys.openpgp.org/";
          };

          gpgsmSettings.with-key-data = true;
        };

        services.gpg-agent = {
          enable = config.programs.gnupg.agent.enable;

          enableScDaemon = config.hardware.gpgSmartcards.enable;
          enableExtraSocket = config.programs.gnupg.agent.enableExtraSocket;

          enableSshSupport = config.programs.gnupg.agent.enableSSHSupport;
          enableBashIntegration = true;

          pinentry.package = config.programs.gnupg.agent.pinentryPackage;
          noAllowExternalCache = false;
          grabKeyboardAndMouse = true;

          verbose = false;
        };
      }
    ];

    environment.systemPackages =
      with pkgs;
      [
        lock
        pgpdump
        pcsc-tools
      ]
      ++ [
        config.programs.gnupg.agent.pinentryPackage
      ];
  };
}
