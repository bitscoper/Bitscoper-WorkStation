# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    environment = {
      systemPackages = with pkgs; [
        waycheck
        wayland-utils
        wev
        windowtolayer
      ];

      sessionVariables = {
        ANKI_WAYLAND = 1;
        EGL_PLATFORM = "wayland";
        GDK_BACKEND = "wayland";
        NIXOS_OZONE_WL = 1;
        SDL_VIDEODRIVER = "wayland";

        _JAVA_AWT_WM_NONREPARENTING = "1";
      };
    };
  };
}
