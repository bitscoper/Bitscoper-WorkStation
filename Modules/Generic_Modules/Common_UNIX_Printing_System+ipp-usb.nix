# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    services = {
      printing = {
        enable = true;
        package = (
          pkgs.cups.override {
            enableSystemd = true;
          }
        );

        drivers =
          with pkgs;
          [
            cups-browsed
            cups-filters
            foomatic-db
            foomatic-db-engine
            foomatic-db-ppds
            foomatic-filters
            gutenprint-bin

            (gutenprint.override {
              cupsSupport = true;
            })
          ]
          ++ pkgs.lib.optionals config.nixpkgs.config.allowUnfree (
            with pkgs;
            [
              foomatic-db-nonfree
              foomatic-db-ppds-withNonfreeDb
            ]
          );

        browsed = {
          enable = true;
          package = pkgs.cups-browsed;
        };

        cups-pdf.enable = true;

        listenAddresses = [
          "*:631"
        ];

        allowFrom = [
          "@LOCAL"
        ];

        browsing = true;
        webInterface = false;

        defaultShared = true;
        startWhenNeeded = true;

        browsedConf = ''
          BrowseRemoteProtocols CUPS dnssd
          BrowseLocalProtocols CUPS
        '';

        extraConf = ''
          DefaultLanguage en
          ServerName ${config.networking.fqdn}
          ServerAlias *
          ServerTokens Full
          ServerAdmin root@${config.networking.fqdn}
          BrowseLocalProtocols all
          BrowseWebIF Off
          HostNameLookups On
          AccessLogLevel config
          AutoPurgeJobs Yes
          PreserveJobHistory Off
          PreserveJobFiles Off
          DirtyCleanInterval 30
          LogTimeFormat standard
        '';

        extraFilesConf = ''
          SystemGroup root wheel lpadmin
        '';

        logLevel = "warn";

        openFirewall = true;
      };

      ipp-usb.enable = true;

      system-config-printer.enable = true;
    };

    programs.system-config-printer.enable = true;

    users.users."${config.customOptions.usernameOfTheNormalUser}".extraGroups = [
      "lp"
      "lpadmin"
    ];
  };
}
