# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    services.icecast = {
      enable = true;

      hostname = config.networking.fqdn;
      listen = {
        address = "0.0.0.0";
        port = 11110; # HTTP
      };

      admin = {
        user = "${config.customOptions.usernameOfTheNormalUser}";
        password = config.customOptions.passwords.password_1;
      };

      extraConfig = ''
        <listen-socket>
          <bind-address>0.0.0.0</bind-address>
          <port>11111</port>
          <ssl>1</ssl>
        </listen-socket>
        <paths>
          <ssl-certificate>${config.customOptions.pathsOfTlsCertificateFiles.concatenated}</ssl-certificate>
        </paths>
        <server-id>${config.networking.fqdn}</server-id>
        <location>${config.networking.fqdn}</location>
        <admin>${config.customOptions.usernameOfTheNormalUser}@${config.networking.fqdn}</admin>
        <authentication>
          <source-password>${config.customOptions.passwords.password_2}</source-password>
          <relay-password>${config.customOptions.passwords.password_2}</relay-password>
        </authentication>
        <directory>
          <yp-url>http://dir.xiph.org/cgi-bin/yp-cgi</yp-url>
        </directory>
        <logging>
          <loglevel>2</loglevel>
        </logging>
      ''; # <loglevel>2</loglevel> = Warn
    };

    networking.firewall.allowedTCPPorts = [
      config.services.icecast.listen.port
    ];

    systemd.services.icecast.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start

    environment.systemPackages = with pkgs; [
      butt
      mixxx
    ];
  };
}
