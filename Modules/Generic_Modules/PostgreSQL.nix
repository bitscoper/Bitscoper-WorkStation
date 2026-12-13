# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    services.postgresql = {
      enable = true;
      package = (
        pkgs.postgresql_19.override {
          # bonjourSupport = config.services.avahi.enable;
          bonjourSupport = false; # FIXME: Build Failure
          curlSupport = true;
          gssSupport = true;
          icuSupport = true;
          jitSupport = true;
          ldapSupport = true;
          nlsSupport = false; # FIXME: Build Failure
          numaSupport = true;
          pamSupport = true;
          perlSupport = true;
          pythonSupport = true;
          selinuxSupport = true;
          systemdSupport = true;
          tclSupport = true;
          uringSupport = true;
        }
      );

      enableTCPIP = true;
      enableJIT = true;

      settings = pkgs.lib.mkForce {
        jit = true;

        listen_addresses = "*";
        port = 5432;

        logging_collector = true;
        log_destination = "syslog";
      };

      authentication = pkgs.lib.mkOverride 10 ''
        local all all md5
        host all all 0.0.0.0/0 md5
        host all all ::/0 md5
        local replication all md5
        host replication all 0.0.0.0/0 md5
        host replication all ::/0 md5
      '';

      checkConfig = true;

      initialScript = pkgs.writeText "postgresqlInitialScript.sql" ''
        ALTER USER postgres WITH PASSWORD '${config.customOptions.passwords.password_1}';
      '';
    };

    networking.firewall.allowedTCPPorts = [
      config.services.postgresql.settings.port
    ];

    systemd.targets.postgresql.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start

    environment.systemPackages = with pkgs; [
      pg_top
      pgbadger
      pgread
    ];
  };
}
