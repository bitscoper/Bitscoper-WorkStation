# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    services.acpid = {
      enable = true;

      # powerEventCommands = '''';
      # acEventCommands = '''';
      # lidEventCommands = '''';

      logEvents = false;
    };

    environment.systemPackages = with pkgs; [
      acpica-tools
      acpidump-all
    ];
  };
}
