# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    environment.systemPackages = with pkgs; [
      # carburetor # FIXME: Build Failure
      onionshare-gui

      (tor-browser.override {
        audioSupport = true;
        libnotifySupport = true;
        libvaSupport = true;
        mediaSupport = true;
        pipewireSupport = config.services.pipewire.enable;
        pulseaudioSupport = config.services.pipewire.pulse.enable;
        waylandSupport = true;
      })
    ];
  };
}
