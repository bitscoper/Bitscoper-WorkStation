# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
let
  tlsCertificateFiles =
    pkgs.runCommand "TLS_Certificate_Files"
      {
        CN = config.networking.fqdn;
      }
      ''
        set -euo pipefail

        mkdir --parents "$out"

        cat > OpenSSL.cnf <<EOF
        [req]
        prompt = no
        distinguished_name = dn
        x509_extensions = v3_ca

        [dn]
        CN = $CN

        [v3_ca]
        basicConstraints = critical, CA:TRUE
        keyUsage = critical, digitalSignature, keyCertSign, cRLSign
        extendedKeyUsage = serverAuth, clientAuth
        subjectKeyIdentifier = hash
        authorityKeyIdentifier = keyid:always
        subjectAltName = @alt_names

        [alt_names]
        DNS.1 = $CN
        DNS.2 = localhost
        IP.1 = 127.0.0.1
        IP.2 = ::1
        EOF

        ${pkgs.lib.getExe pkgs.openssl} ecparam -name prime256v1 -genkey -noout -out "$out/Private.key"
        # ${pkgs.lib.getExe pkgs.openssl} genpkey -algorithm EC -pkeyopt ec_paramgen_curve:prime256v1 -out "$out/Private.key"

        ${pkgs.lib.getExe pkgs.openssl} req -new -x509 -sha256 -key "$out/Private.key" -out "$out/Certificate.crt" -days 365 -config OpenSSL.cnf

        cat "$out/Private.key" "$out/Certificate.crt" > "$out/Concatenated.pem"

        cp "$out/Certificate.crt" "$out/CA_Certificate.crt"
      '';
in
{
  _class = "nixos";

  options = {
    customOptions.pathsOfTlsCertificateFiles = {
      caCertificate = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "CA Certificate";
      };

      certificate = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Certificate";
      };

      privateKey = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Private Key";
      };

      concatenated = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Concatenated";
      };
    };
  };

  config = {
    customOptions.pathsOfTlsCertificateFiles = {
      caCertificate = "${tlsCertificateFiles}/CA_Certificate.crt";
      certificate = "${tlsCertificateFiles}/Certificate.crt";
      privateKey = "${tlsCertificateFiles}/Private.key";
      concatenated = "${tlsCertificateFiles}/Concatenated.pem";
    };

    security.pki.certificateFiles = [
      config.customOptions.pathsOfTlsCertificateFiles.caCertificate
    ];
  };
}
