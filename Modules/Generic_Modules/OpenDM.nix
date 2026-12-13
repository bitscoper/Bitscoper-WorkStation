# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    nixpkgs.overlays = [
      (final: previous: {
        opendm = previous.stdenv.mkDerivation {
          pname = "opendm";
          version = "main";

          src = fetchGit {
            url = "https://github.com/nadermkhan/opendm.git";
            ref = "main";
            submodules = true;
          };

          nativeBuildInputs = with previous; [
            cmake
            ninja
            pkg-config
            wrapGAppsHook4
          ];

          buildInputs = with previous; [
            curl
            gtk4
            libadwaita
            nlohmann_json
            openssl
            zlib
          ];

          postPatch = ''
            substituteInPlace CMakeLists.txt --replace-warn '"/etc/' '"$out/etc/' --replace-warn ' /etc/' ' $out/etc/'
          '';
        };
      })
    ];

    environment = {
      systemPackages = with pkgs; [
        opendm
      ];

      etc = {
        "opt/chrome/native-messaging-hosts/com.opendm.host.json" = {
          enable = true;

          source = "${pkgs.opendm}/etc/opt/chrome/native-messaging-hosts/com.opendm.host.json";

          target = "opt/chrome/native-messaging-hosts/com.opendm.host.json";
        };

        "chromium/native-messaging-hosts/com.opendm.host.json" = {
          enable = true;

          source = "${pkgs.opendm}/etc/chromium/native-messaging-hosts/com.opendm.host.json";

          target = "chromium/native-messaging-hosts/com.opendm.host.json";
        };
      };
    };
  };
}
