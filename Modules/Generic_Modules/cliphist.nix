# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    environment.systemPackages = with pkgs; [
      cliphist
      wl-clipboard
    ];

    customOptions.commandsOnStartOfHyprland = [
      "hl.exec_cmd(\"uwsm-app -- wl-paste --type text --watch cliphist store\")"
      "hl.exec_cmd(\"uwsm-app -- wl-paste --type image --watch cliphist store\")"
    ];

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        wayland.windowManager.hyprland.settings = {
          bind = [
            {
              _args = [
                "SUPER + SPACE"
                (pkgs.lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"cliphist list | rofi -dmenu -sync -window-title 'Clipboard' -p 'Clipboard' | cliphist decode | wl-copy\")")
              ];
            }
          ];
        };
      }
    ];
  };
}
