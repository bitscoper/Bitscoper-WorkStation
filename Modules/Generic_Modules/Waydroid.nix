# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    virtualisation.waydroid = {
      enable = true;
      package = (
        pkgs.waydroid.override {
          withNftables = config.networking.nftables.enable;
        }
      );
    };

    environment.systemPackages = with pkgs; [
      waydroid-helper
    ];

    systemd = {
      packages = with pkgs; [
        waydroid-helper
      ];

      services.waydroid-container.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
    };
  };
}
