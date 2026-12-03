# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  config = {
    i18n = {
      defaultCharset = "UTF-8";

      localeCharsets = {
        LC_ADDRESS = config.i18n.defaultCharset;
        LC_COLLATE = config.i18n.defaultCharset;
        LC_CTYPE = config.i18n.defaultCharset;
        LC_IDENTIFICATION = config.i18n.defaultCharset;
        LC_MEASUREMENT = config.i18n.defaultCharset;
        LC_MESSAGES = config.i18n.defaultCharset;
        LC_MONETARY = config.i18n.defaultCharset;
        LC_NAME = config.i18n.defaultCharset;
        LC_NUMERIC = config.i18n.defaultCharset;
        LC_PAPER = config.i18n.defaultCharset;
        LC_TELEPHONE = config.i18n.defaultCharset;
        LC_TIME = config.i18n.defaultCharset;

        LC_ALL = config.i18n.defaultCharset;
      };

      defaultLocale = "en_US.UTF-8";
      extraLocales = "all";

      extraLocaleSettings = {
        LC_ADDRESS = config.i18n.defaultLocale;
        LC_COLLATE = config.i18n.defaultLocale;
        LC_CTYPE = config.i18n.defaultLocale;
        LC_IDENTIFICATION = config.i18n.defaultLocale;
        LC_MEASUREMENT = config.i18n.defaultLocale;
        LC_MESSAGES = config.i18n.defaultLocale;
        LC_MONETARY = config.i18n.defaultLocale;
        LC_NAME = config.i18n.defaultLocale;
        LC_NUMERIC = config.i18n.defaultLocale;
        LC_PAPER = config.i18n.defaultLocale;
        LC_TELEPHONE = config.i18n.defaultLocale;
        LC_TIME = config.i18n.defaultLocale;

        LC_ALL = config.i18n.defaultLocale;
      };
    };

    environment = {
      systemPackages = with pkgs; [
        stdenv.cc.libc.out # Includes Locales
      ];

      pathsToLink = [
        "/share/i18n"
      ];
    };

    system.activationScripts = {
      linkLocales = ''
        set -euo pipefail

        mkdir --parents /usr/share/i18n
        ln --symbolic --force --no-dereference /run/current-system/sw/share/i18n/locales /usr/share/i18n/locales
      '';
    };
  };
}
