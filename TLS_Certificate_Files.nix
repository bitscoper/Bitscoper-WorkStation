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

        mkdir -p "$out"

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

        ${pkgs.openssl}/bin/openssl ecparam -name prime256v1 -genkey -noout -out "$out/Private.key"
        # ${pkgs.openssl}/bin/openssl genpkey -algorithm EC -pkeyopt ec_paramgen_curve:prime256v1 -out "$out/Private.key"

        ${pkgs.openssl}/bin/openssl req -new -x509 -sha256 -key "$out/Private.key" -out "$out/Certificate.crt" -days 365 -config OpenSSL.cnf

        cat "$out/Private.key" "$out/Certificate.crt" > "$out/Concatenated.pem"

        cp "$out/Certificate.crt" "$out/CA_Certificate.crt"
      '';
in
{
  options = {
    customOptions.pathsOfTlsCertificateFiles = {
      caCertificate = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "CA Certificate";
        default = "";
        example = "";
      };

      certificate = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Certificate";
        default = "";
        example = "";
      };

      privateKey = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Private Key";
        default = "";
        example = "";
      };

      concatenated = pkgs.lib.mkOption {
        type = pkgs.lib.types.str;
        internal = false;
        visible = true;
        readOnly = false;
        description = "Concatenated";
        default = "";
        example = "";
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
