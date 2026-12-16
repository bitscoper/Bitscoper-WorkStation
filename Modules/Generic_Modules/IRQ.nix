# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    boot.kernelParams = [
      "threadirqs"
    ];

    services.irqbalance = {
      enable = true;
      package = (
        pkgs.irqbalance.override {
          enableSystemd = true;
        }
      );
    };
  };
}
