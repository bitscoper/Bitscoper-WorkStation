# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    services = {
      journald = {
        settings = {
          Journal = {
            ForwardToSyslog = false;
            Storage = "persistent";
          };
        };
      };
    };

    environment.systemPackages = with pkgs; [
      kdePackages.kjournald
    ];

    users.users.normal.extraGroups = [
      "systemd-journal"
    ];
  };
}
