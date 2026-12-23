# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    virtualisation = {
      podman = {
        enable = true;
        package = pkgs.podman;
        extraRuntimes = with pkgs; [
          runc
        ];

        dockerCompat = true;
        dockerSocket.enable = true;

        networkSocket = {
          enable = true;

          server = "ghostunnel";

          listenAddress = "0.0.0.0";
          port = 2376;

          tls = {
            cert = config.customOptions.pathsOfTlsCertificateFiles.certificate;
            key = config.customOptions.pathsOfTlsCertificateFiles.privateKey;

            cacert = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
          };

          openFirewall = true;
        };

        defaultNetwork.settings.dns_enabled = true;

        autoPrune.enable = true;
      };

      oci-containers.backend = "podman";
    };

    services.cockpit.plugins = with pkgs; [
      cockpit-podman
    ];

    networking.firewall.allowedTCPPorts = [
      config.virtualisation.podman.networkSocket.port
    ];

    systemd = {
      services = {
        podman-clean-transient.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
        podman-restart.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start

        ghostunnel-server-podman-socket.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
      };

      sockets.podman.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start

      timers = {
        podman-auto-update.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
        podman-prune.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
      };

      user = {
        services = {
          podman-clean-transient.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
          podman-restart.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
        };

        sockets.podman.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start

        timers.podman-auto-update.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
      };
    };

    environment = {
      systemPackages =
        with pkgs;
        [
          compose2nix
          diffoci
          dive
          podman-compose
          pods
        ]
        ++ config.virtualisation.podman.extraRuntimes;

      shellAliases = {
        start_podman = "sudo systemctl start podman.socket ghostunnel-server-podman-socket.service podman-clean-transient.service podman-restart.service podman-auto-update.timer podman-prune.timer; systemctl --user start podman.socket podman-clean-transient.service podman-restart.service podman-auto-update.timer";

        stop_podman = "systemctl --user stop podman.socket podman.service podman-clean-transient.service podman-restart.service podman-auto-update.timer podman-auto-update.service; sudo systemctl stop podman.socket podman.service ghostunnel-server-podman-socket.service podman-clean-transient.service podman-restart.service podman-auto-update.timer podman-auto-update.service podman-prune.timer podman-prune.service";
      };
    };

    users.users."${config.customOptions.usernameOfTheNormalUser}".extraGroups = [
      "podman"
    ];
  };
}
