# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    programs.thunderbird = {
      enable = true;
      package = pkgs.thunderbird-latest;

      languagePacks = [
        "en-US"
      ];

      policies = {
        ExtensionSettings =
          let
            linkFormat =
              linkPart: "https://addons.thunderbird.net/thunderbird/downloads/latest/${linkPart}/latest.xpi";
          in
          {
            "{a62ef8ec-5fdc-40c2-873c-223b8a6925cc}" = {
              install_url = linkFormat "provider-for-google-calendar";
              installation_mode = "normal_installed";
              updates_disabled = false;
            };

            "uBlock0@raymondhill.net" = {
              install_url = linkFormat "ublock-origin";
              installation_mode = "normal_installed";
              updates_disabled = false;
            };
          };
      };

      preferencesStatus = "locked";
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        wayland.windowManager.hyprland.settings.bind = [
          {
            _args = [
              "XF86Mail"
              (pkgs.lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"uwsm-app -- thunderbird.desktop\")")
            ];
          }
        ];
      }
    ];
  };
}
