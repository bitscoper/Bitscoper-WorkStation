# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    environment.systemPackages = with pkgs; [
      wayscriber
    ];

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        wayland.windowManager.hyprland.settings.bind = [
          {
            _args = [
              "SUPER + A"
              (pkgs.lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"wayscriber --no-tray --active\")")
            ];
          }
        ];
      }
    ];
  };
}
