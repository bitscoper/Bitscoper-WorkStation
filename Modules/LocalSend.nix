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

      # nix-ld.libraries = with pkgs; [
      #   zlib
      # ]; # FIXME: libz.so.1
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        wayland.windowManager.hyprland.settings.bind = [
          {
            _args = [
              "SUPER + S"
              (pkgs.lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"uwsm-app -- LocalSend.desktop\")")
            ];
          }
        ];
      }
    ];
  };
}
