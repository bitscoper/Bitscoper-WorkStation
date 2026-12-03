# By Abdullah As-Sadeed

{
  config,
  ...
}:
{
  config = {
    programs.command-not-found.enable = true;

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.command-not-found.enable = config.programs.command-not-found.enable;
      }
    ];
  };
}
