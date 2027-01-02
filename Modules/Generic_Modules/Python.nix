# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    environment.systemPackages = with pkgs; [
      cyclonedx-python

      (python315.withPackages (
        packageSet: with packageSet; [
          matplotlib
          numpy
          pandas
          seaborn
          streamlit
        ]
      ))
    ];

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.matplotlib = {
          enable = true;

          config.axes.grid = true;
        };
      }
    ];
  };
}
