# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    services.phpfpm = {
      phpPackage =
        (pkgs.php86.override {
          apxs2Support = false;
          argon2Support = true;
          cgiSupport = true;
          cgotoSupport = true;
          cliSupport = true;
          embedSupport = true;
          fpmSupport = true;
          ipv6Support = true;
          pearSupport = true;
          pharSupport = true;
          phpdbgSupport = true;
          staticSupport = true;
          systemdSupport = true;
          valgrindSupport = true;
          zendMaxExecutionTimersSupport = true;
          zendSignalsSupport = true;
          ztsSupport = true;
        }).buildEnv
          {
            extensions =
              {
                enabled,
                all,
              }:
              enabled
              ++ (with all; [
                # decimal # BUG: Marked as Broken
                # gnupg # BUG: Marked as Broken
                # grpc # BUG: Marked as Broken
                # imap # BUG: Marked as Broken
                # inotify # Build Failure
                # memprof # FIXME: Build Failure
                # smbclient # BUG: Marked as Broken
                # xdebug # BUG: Marked as Broken
                # xml # Already Added
                # yaml # BUG: Marked as Broken
                bcmath
                bz2
                calendar
                ctype
                curl
                dom
                exif
                fileinfo
                filter
                ftp
                iconv
                imagick
                intl
                mailparse
                mbstring
                meminfo
                mysqli
                openssl
                pcntl
                pgsql
                posix
                readline
                session
                simplexml
                sockets
                sodium
                sqlite3
                ssh2
                systemd
                uuid
                xmlreader
                xmlwriter
                xsl
                zip
                zlib
                zstd
              ]);

            extraConfig = config.services.phpfpm.phpOptions;
          };

      settings.log_level = "warning";

      phpOptions = ''
        default_charset = "UTF-8"
        error_reporting = E_ALL
        display_errors = Off
        log_errors = On
        cgi.force_redirect = 1
        expose_php = Off
        file_uploads = On
        session.cookie_lifetime = 0
        session.use_cookies = 1
        session.use_only_cookies = 1
        session.use_strict_mode = 1
        session.cookie_httponly = 1
        session.cookie_secure = 1
        session.cookie_samesite = "Strict"
        session.gc_maxlifetime = 43200
        session.use_trans_sid = 0
        session.cache_limiter = nocache
        xdebug.mode=debug
      '';
    };

    environment.systemPackages = [
      config.services.phpfpm.phpPackage
    ];
  };
}
