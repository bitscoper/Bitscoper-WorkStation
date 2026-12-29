# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    system.activationScripts.copyOnlyOfficeFonts =
      let
        fonts = config.fonts.packages;
      in
      ''
        DIRECTORY="/var/lib/onlyoffice-fonts/"
        mkdir -p "$DIRECTORY"

        ${pkgs.lib.concatMapStrings (package: ''
          if [ -d "${package}/share/fonts" ]; then
            find "${package}/share/fonts" -type f \( \
              -name "*.bdf" -o \
              -name "*.otf" -o \
              -name "*.pcf" -o \
              -name "*.pfa" -o \
              -name "*.pfb" -o \
              -name "*.ttc" -o \
              -name "*.ttf" \
            \) -exec cp -f {} "$DIRECTORY" \;
          fi
        '') fonts}

        chmod -R 777 "$DIRECTORY"
      '';

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.onlyoffice = {
          enable = true;
          package = pkgs.onlyoffice-desktopeditors;
        };

        home.activation.copyOnlyOfficeFonts = ''
          mkdir -p $HOME/.local/share/fonts/
          cp -f /var/lib/onlyoffice-fonts/* $HOME/.local/share/fonts/ || true
          ${pkgs.fontconfig}/bin/fc-cache -f $HOME/.local/share/fonts/
        '';
      }
    ];

    xdg.mime.defaultApplications = {
      "application/vnd.oasis.opendocument.text" = "onlyoffice-desktopeditors.desktop"; # .odt
      "application/msword" = "onlyoffice-desktopeditors.desktop"; # .doc
      "application/vnd.openxmlformats-officedocument.wordprocessingml.document" =
        "onlyoffice-desktopeditors.desktop"; # .docx
      "application/vnd.openxmlformats-officedocument.wordprocessingml.template" =
        "onlyoffice-desktopeditors.desktop"; # .dotx

      "application/vnd.oasis.opendocument.spreadsheet" = "onlyoffice-desktopeditors.desktop"; # .ods
      "application/vnd.ms-excel" = "onlyoffice-desktopeditors.desktop"; # .xls
      "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" =
        "onlyoffice-desktopeditors.desktop"; # .xlsx
      "application/vnd.openxmlformats-officedocument.spreadsheetml.template" =
        "onlyoffice-desktopeditors.desktop"; # .xltx

      "application/vnd.oasis.opendocument.presentation" = "onlyoffice-desktopeditors.desktop"; # .odp
      "application/vnd.ms-powerpoint" = "onlyoffice-desktopeditors.desktop"; # .ppt
      "application/vnd.openxmlformats-officedocument.presentationml.presentation" =
        "onlyoffice-desktopeditors.desktop"; # .pptx
      "application/vnd.openxmlformats-officedocument.presentationml.template" =
        "onlyoffice-desktopeditors.desktop"; # .potx
    };
  };
}
