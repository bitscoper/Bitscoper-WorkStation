# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.chromium = {
          enable = true;
          package = pkgs.ungoogled-chromium;

          dictionaries = with pkgs.hunspellDictsChromium; [
            en_US
          ];

          extensions =
            let
              createExtensionFromStoreFor =
                browserVersion:
                {
                  id,
                  version,
                }:
                {
                  inherit id version;

                  crxPath = builtins.fetchurl {
                    url = "https://clients2.google.com/service/update2/crx?response=redirect&acceptformat=crx2,crx3&prodversion=${browserVersion}&x=id%3D${id}%26installsource%3Dondemand%26uc";
                    name = "${id}.crx";
                  };
                };

              createExtensionFromStore = createExtensionFromStoreFor (
                pkgs.lib.versions.major
                  config.home-manager.users."${config.customOptions.usernameOfTheNormalUser
                  }".programs.chromium.package.version
              );

              createExtensionFromAnywhere =
                {
                  id,
                  version,
                  url,
                }:
                {
                  inherit id version;

                  crxPath = builtins.fetchurl {
                    inherit url;
                    name = "${id}.crx";
                  };
                };
            in
            [
              (createExtensionFromStore {
                id = "bkkmolkhemgaeaeggcmfbghljjjoofoh";
                version = "5.0.0";
              }) # "Catppuccin Chrome Theme - Mocha"

              (createExtensionFromAnywhere {
                id = "ocaahdebbfolfmndjeplogmgcagdmblk";
                version = "1.5.5.4";
                url = "https://github.com/NeverDecaf/chromium-web-store/releases/download/v1.5.5.4/Chromium.Web.Store.crx";
              }) # "Chromium Web Store"

              (createExtensionFromStore {
                id = "ldpochfccmkkmhdbclfhpagapcfdljkj";
                version = "3.0.3";
              }) # "Decentraleyes"

              (createExtensionFromStore {
                id = "oboonakemofpalcgghocfoadofidjkkk";
                version = "1.10.5.1";
              }) # "KeePassXC-Browser"

              (createExtensionFromStore {
                id = "cnojnbdhbhnkbcieeekonklommdnndci";
                version = "8.5.4";
              }) # "Search by Image"

              (createExtensionFromStore {
                id = "mpiodijhokgodhhofbcjdecpffjipkle";
                version = "1.48.0";
              }) # "SingleFile"

              (createExtensionFromStore {
                id = "mnjggcdmjocbbbhaepdhchncahnbgone";
                version = "6.1.6";
              }) # "SponsorBlock for YouTube - Skip Sponsorships"

              (createExtensionFromStore {
                id = "ddkjiahejlhfcafbddmgiahcphecmpfh";
                version = "2026.1218.1630";
              }) # "uBlock Origin Lite"

              (createExtensionFromStore {
                id = "jabopobgcpjmedljpbcaablpmlmfcogm";
                version = "3.3.0";
              }) # "WhatFont"
            ]; # FIXME: Requires Multiple Invocation
        };

        catppuccin.chromium.enable = false; # Done Manually Instead

        wayland.windowManager.hyprland.settings.bind = [
          {
            _args = [
              "SUPER + W"
              (pkgs.lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"chromium-browser\")")
            ];
          }
          {
            _args = [
              "SUPER + SHIFT + W"
              (pkgs.lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"chromium-browser --incognito\")")
            ];
          }
        ];
      }
    ];

    xdg.mime.defaultApplications = {
      "x-scheme-handler/http" = "chromium-browser.desktop";
      "x-scheme-handler/https" = "chromium-browser.desktop";
    };
  };
}
