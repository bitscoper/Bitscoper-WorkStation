# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    services.acpid = {
      enable = true;

      logEvents = false;
    };

    environment.systemPackages = with pkgs; [
      acpica-tools
      acpidump-all
    ];
  };
}
