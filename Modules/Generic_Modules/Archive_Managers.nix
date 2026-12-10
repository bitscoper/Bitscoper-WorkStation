# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  config = {
    environment.systemPackages =
      with pkgs;
      [
        xarchiver

        android-backup-extractor
        arj
        binutils
        brotli
        bzip2
        bzip3
        cabextract
        cpio
        dar
        dmg2img
        dpkg
        extract-dtb
        gnutar
        gzip
        lhasa
        lrzip
        lz4
        lzham
        lzip
        lziprecover
        lzop
        ncompress
        pbzx
        rpmextract
        rzip
        sharutils
        sit
        snzip
        unarc
        unzip
        wimlib
        xar
        xz
        zip
        zpaq
        zstd

        (_7zz.overrideAttrs (oldAttributes: {
          pname = "7z";

          outputs = [
            "out"
          ];

          buildPhase = ''
            runHook preBuild

            cd ../Alone7z
            make -f ../../cmpl_gcc.mak $makeFlags -j$NIX_BUILD_CORES

            runHook postBuild
          '';

          installPhase = ''
            runHook preInstall

            install -Dm755 b/g/7zr $out/bin/7z

            runHook postInstall
          '';

          postInstall = "";
        }))
      ]
      ++ pkgs.lib.optionals config.nixpkgs.config.allowUnfree (
        with pkgs;
        [
          lha
          rar
        ]
      );

    xdg.mime.defaultApplications = {
      "application/bzip2" = "xarchiver.desktop";
      "application/epub+zip" = "xarchiver.desktop";
      "application/gzip" = "xarchiver.desktop";
      "application/java-archive" = "xarchiver.desktop";
      "application/vnd.android.app-bundle" = "xarchiver.desktop";
      "application/vnd.android.package-archive" = "xarchiver.desktop";
      "application/vnd.appimage" = "xarchiver.desktop";
      "application/vnd.bzip3" = "xarchiver.desktop";
      "application/vnd.debian.binary-package" = "xarchiver.desktop";
      "application/vnd.efi.iso" = "xarchiver.desktop";
      "application/vnd.ms-cab-compressed" = "xarchiver.desktop";
      "application/vnd.ms-htmlhelp" = "xarchiver.desktop";
      "application/vnd.openofficeorg.extension" = "xarchiver.desktop";
      "application/vnd.rar" = "xarchiver.desktop";
      "application/vnd.snap" = "xarchiver.desktop";
      "application/vnd.squashfs" = "xarchiver.desktop";
      "application/x-7z-compressed-tar" = "xarchiver.desktop";
      "application/x-7z-compressed" = "xarchiver.desktop";
      "application/x-ace" = "xarchiver.desktop";
      "application/x-alz" = "xarchiver.desktop";
      "application/x-ar" = "xarchiver.desktop";
      "application/x-archive" = "xarchiver.desktop";
      "application/x-arj" = "xarchiver.desktop";
      "application/x-brotli" = "xarchiver.desktop";
      "application/x-bzip-brotli-tar" = "xarchiver.desktop";
      "application/x-bzip-compressed-tar" = "xarchiver.desktop";
      "application/x-bzip" = "xarchiver.desktop";
      "application/x-bzip1-compressed-tar" = "xarchiver.desktop";
      "application/x-bzip1" = "xarchiver.desktop";
      "application/x-bzip2-compressed-tar" = "xarchiver.desktop";
      "application/x-bzip2" = "xarchiver.desktop";
      "application/x-bzip3-compressed-tar" = "xarchiver.desktop";
      "application/x-bzip3" = "xarchiver.desktop";
      "application/x-cabinet" = "xarchiver.desktop";
      "application/x-cd-image" = "xarchiver.desktop";
      "application/x-chrome-extension" = "xarchiver.desktop";
      "application/x-compress" = "xarchiver.desktop";
      "application/x-compressed-tar" = "xarchiver.desktop";
      "application/x-cpio-compressed" = "xarchiver.desktop";
      "application/x-cpio" = "xarchiver.desktop";
      "application/x-deb" = "xarchiver.desktop";
      "application/x-ear" = "xarchiver.desktop";
      "application/x-gtar" = "xarchiver.desktop";
      "application/x-gzip" = "xarchiver.desktop";
      "application/x-java-archive" = "xarchiver.desktop";
      "application/x-lha" = "xarchiver.desktop";
      "application/x-lhz" = "xarchiver.desktop";
      "application/x-lrzip-compressed-tar" = "xarchiver.desktop";
      "application/x-lrzip" = "xarchiver.desktop";
      "application/x-lz4-compressed-tar" = "xarchiver.desktop";
      "application/x-lz4" = "xarchiver.desktop";
      "application/x-lzip-compressed-tar" = "xarchiver.desktop";
      "application/x-lzip" = "xarchiver.desktop";
      "application/x-lzma-compressed-tar" = "xarchiver.desktop";
      "application/x-lzma" = "xarchiver.desktop";
      "application/x-lzop" = "xarchiver.desktop";
      "application/x-ms-dos-executable" = "xarchiver.desktop";
      "application/x-ms-wim" = "xarchiver.desktop";
      "application/x-rar-compressed " = "xarchiver.desktop";
      "application/x-rar-compressed" = "xarchiver.desktop";
      "application/x-rar" = "xarchiver.desktop";
      "application/x-rpm" = "xarchiver.desktop";
      "application/x-rzip-compressed-tar" = "xarchiver.desktop";
      "application/x-rzip" = "xarchiver.desktop";
      "application/x-source-rpm" = "xarchiver.desktop";
      "application/x-stuffit" = "xarchiver.desktop";
      "application/x-tar" = "xarchiver.desktop";
      "application/x-tarz" = "xarchiver.desktop";
      "application/x-tzo" = "xarchiver.desktop";
      "application/x-war" = "xarchiver.desktop";
      "application/x-xar" = "xarchiver.desktop";
      "application/x-xpinstall" = "xarchiver.desktop";
      "application/x-xz-compressed-tar" = "xarchiver.desktop";
      "application/x-xz" = "xarchiver.desktop";
      "application/x-zip-compressed-fb2" = "xarchiver.desktop";
      "application/x-zip-compressed" = "xarchiver.desktop";
      "application/x-zip" = "xarchiver.desktop";
      "application/x-zoo" = "xarchiver.desktop";
      "application/x-zpaq" = "xarchiver.desktop";
      "application/x-zstd-compressed-tar" = "xarchiver.desktop";
      "application/zip" = "xarchiver.desktop";
      "application/zstd" = "xarchiver.desktop";
    };
  };
}
