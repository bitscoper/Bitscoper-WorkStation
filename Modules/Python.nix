# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    environment.systemPackages = with pkgs; [
      cyclonedx-python
      streamlit

      (
        (python315FreeThreading.override {
          bluezSupport = config.hardware.bluetooth.enable;
          enableDebug = config.environment.enableDebugInfo;
          enableGIL = true;
          enableLTO = true;
          enableNoSemanticInterposition = true;
          enableOptimizations = true;
          mimetypesSupport = true;
          withExpat = true;
          withGdbm = true;
          withMinimalDeps = false;
          withMpdecimal = true;
          withOpenssl = true;
          withReadline = true;
          withSqlite = true;
          withZlib = true;
          withZstd = true;
        }).withPackages
          (
            packageSet: with packageSet; [
              # matplotlib
              # numpy
              # pandas
              # pyqt6
              # seaborn
            ]
          )
      )
    ];

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.matplotlib = {
          enable = true;

          config = {
            backend = "QtAgg";

            axes = {
              grid = true;
            };
          };
        };
      }
    ];
  };
}
