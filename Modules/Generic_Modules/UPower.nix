# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    services.upower = {
      enable = true;
      package = (
        pkgs.upower.override {
          withDocs = true;
          withIntrospection = true;

        }
      );

      allowRiskyCriticalPowerAction = false;
      criticalPowerAction = "PowerOff";

      ignoreLid = true;
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        services.poweralertd.enable = true;
      }
    ];
  };
}
