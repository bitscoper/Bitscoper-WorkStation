# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    boot.kernelParams = [
      "audit=0"
    ];

    security = {
      audit.enable = false;
      auditd.enable = false;
    };

    services.journald.settings.Journal = {
      Audit = false;

      ForwardToSyslog = false;
      Storage = "persistent";
    };

    environment.systemPackages = with pkgs; [
      kdePackages.kjournald
    ];

    users.users."${config.customOptions.usernameOfTheNormalUser}".extraGroups = [
      "systemd-journal"
    ];
  };
}
