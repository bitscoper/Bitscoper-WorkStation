# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    programs = {
      localsend = {
        enable = true;
        package = pkgs.localsend;

        openFirewall = true;
      };
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        wayland.windowManager.hyprland.settings.bind = [
          # {
          #   _args = [
          #     "SUPER + S"
          #     (pkgs.lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"uwsm-app -- LocalSend.desktop\")")
          #   ];
          # }

          {
            _args = [
              "SUPER + S"
              (pkgs.lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"uwsm-app -- steam-run localsend_app\")")
            ];
          }
        ];
      }
    ];
  };
}
