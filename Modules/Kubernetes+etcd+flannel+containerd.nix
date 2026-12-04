# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
let
  schedulerTlsCertificateFiles =
    pkgs.runCommand "Kubernetes_Scheduler_TLS_Certificate_Files"
      {
        nativeBuildInputs = with pkgs; [
          openssl
        ];
      }
      ''
        set -euo pipefail

        mkdir -p "$out"

        openssl genpkey -algorithm EC -pkeyopt ec_paramgen_curve:prime256v1 -out "$out/Private.key"

        openssl req -new -key "$out/Private.key" -out Scheduler.csr -subj "/CN=system:kube-scheduler"

        cat > Scheduler_Extensions.cnf <<EOF
        [scheduler_tls_certificate]
        basicConstraints = critical, CA:FALSE
        keyUsage = critical, digitalSignature
        extendedKeyUsage = clientAuth
        subjectKeyIdentifier = hash
        authorityKeyIdentifier = keyid,issuer
        EOF

        serial="$(openssl rand -hex 16)"

        openssl x509 -req -in Scheduler.csr -CA "${config.customOptions.pathsOfTlsCertificateFiles.caCertificate}" -CAkey "${config.customOptions.pathsOfTlsCertificateFiles.privateKey}" -set_serial "0x$serial" -out "$out/Certificate.crt" -days 365 -sha512 -extfile Scheduler_Extensions.cnf -extensions scheduler_tls_certificate
      '';

  administratorTlsCertificateFiles =
    pkgs.runCommand "Kubernetes_Administrator_TLS_Certificate_Files"
      {
        nativeBuildInputs = with pkgs; [
          openssl
        ];
      }
      ''
        set -euo pipefail

        mkdir -p "$out"

        openssl genpkey -algorithm EC -pkeyopt ec_paramgen_curve:prime256v1 -out "$out/Private.key"

        openssl req -new -key "$out/Private.key" -out Administrator.csr -subj "/O=system:masters/CN=cluster-admin"

        cat > Administrator_Extensions.cnf <<EOF
        [administrator_tls_certificate]
        basicConstraints = critical, CA:FALSE
        keyUsage = critical, digitalSignature
        extendedKeyUsage = clientAuth
        subjectKeyIdentifier = hash
        authorityKeyIdentifier = keyid,issuer
        EOF

        printf '1000\n' > CA.srl

        openssl x509 -req -in Administrator.csr -CA "${config.customOptions.pathsOfTlsCertificateFiles.caCertificate}" -CAkey "${config.customOptions.pathsOfTlsCertificateFiles.privateKey}" -CAserial CA.srl -out "$out/Certificate.crt" -days 365 -sha512 -extfile Administrator_Extensions.cnf -extensions administrator_tls_certificate
      '';

  administratorKubeconfig = config.services.kubernetes.lib.mkKubeConfig "cluster-admin" {
    server = config.services.kubernetes.apiserverAddress;

    caFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
    certFile = "${administratorTlsCertificateFiles}/Certificate.crt";
    keyFile = "${administratorTlsCertificateFiles}/Private.key";
  };

  bootstrapAddonFiles = pkgs.lib.mapAttrsToList (
    name: resource: pkgs.writeText "kubernetes-bootstrap-${name}.json" (builtins.toJSON resource)
  ) config.services.kubernetes.addonManager.bootstrapAddons;
in
{
  config = {
    virtualisation.containerd.enable = true;

    services = {
      etcd = {
        enable = true;
        package = pkgs.etcd;

        name = config.networking.fqdn;
        trustedCaFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
        certFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
        keyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;

        clientCertAuth = true;
        listenClientUrls = [
          "https://0.0.0.0:2379"
        ];
        advertiseClientUrls = [
          "https://${config.networking.fqdn}:2379"
        ];

        peerClientCertAuth = true;
        peerTrustedCaFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
        peerCertFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
        peerKeyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;
        listenPeerUrls = [
          "https://0.0.0.0:2380"
        ];
        initialAdvertisePeerUrls = [
          "https://${config.networking.fqdn}:2380"
        ];

        initialCluster = [
          "${config.networking.fqdn}=https://${config.networking.fqdn}:2380"
        ];

        extraConf = {
          "CORS" = "*";
        };

        openFirewall = true;
      };

      flannel = {
        enable = true;
        package = pkgs.flannel;

        nodeName = config.networking.fqdn;

        storageBackend = "kubernetes";
        kubeconfig = config.services.kubernetes.lib.mkKubeConfig "flannel" {
          server = config.services.kubernetes.apiserverAddress;

          caFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
          certFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
          keyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;
        };
      };

      kubernetes = {
        package = pkgs.kubernetes;

        roles = [
          "master"
          "node"
        ];

        pki.enable = false; # Done Manually Instead
        easyCerts = false; # Done Manually Instead

        masterAddress = config.networking.fqdn;
        caFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;

        apiserverAddress = "https://${config.networking.fqdn}:6443";

        kubeconfig = {
          server = config.services.kubernetes.apiserverAddress;

          caFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
          certFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
          keyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;
        };

        addonManager = {
          enable = true;

          bootstrapAddons = {
            clusterAdministrator = {
              apiVersion = "rbac.authorization.k8s.io/v1";
              kind = "ClusterRoleBinding";

              metadata.name = "clusterAdministrator";

              roleRef = {
                apiGroup = "rbac.authorization.k8s.io";
                kind = "ClusterRole";
                name = "cluster-admin";
              };

              subjects = [
                {
                  kind = "User";
                  name = config.networking.fqdn;
                  apiGroup = "rbac.authorization.k8s.io";
                }
              ];
            };
          };
        };

        addons.dns = {
          enable = true;

          clusterDomain = config.networking.fqdn;

          reconcileMode = "Reconcile";
        };

        proxy = {
          enable = true;

          hostname = config.networking.fqdn;
          bindAddress = "0.0.0.0";

          kubeconfig = {
            server = config.services.kubernetes.apiserverAddress;

            caFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
            certFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
            keyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;
          };
        };

        flannel = {
          enable = true;

          openFirewallPorts = true;
        };

        apiserver = {
          enable = true;

          tlsCertFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
          tlsKeyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;
          bindAddress = "0.0.0.0";
          securePort = 6443;

          storageBackend = "etcd3";
          etcd = {
            servers = [
              "https://${config.networking.fqdn}:2379"
            ];

            caFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
            certFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
            keyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;
          };

          apiAudiences = "api,https://kubernetes.default.svc.${config.networking.fqdn}";

          clientCaFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;

          proxyClientCertFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
          proxyClientKeyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;

          kubeletClientCaFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
          kubeletClientCertFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
          kubeletClientKeyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;

          serviceAccountIssuer = "https://kubernetes.default.svc.${config.networking.fqdn}";
          serviceAccountKeyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;
          serviceAccountSigningKeyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;

          allowPrivileged = false;
        };

        controllerManager = {
          enable = true;

          rootCaFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
          tlsCertFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
          tlsKeyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;
          bindAddress = "0.0.0.0";
          securePort = 10252;

          serviceAccountKeyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;

          leaderElect = true;

          kubeconfig = {
            server = config.services.kubernetes.apiserverAddress;

            caFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
            certFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
            keyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;
          };

          allocateNodeCIDRs = true;
        };

        scheduler = {
          enable = true;

          address = "0.0.0.0";
          port = 10251;

          leaderElect = true;

          kubeconfig = {
            server = config.services.kubernetes.apiserverAddress;

            caFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
            certFile = "${schedulerTlsCertificateFiles}/Certificate.crt";
            keyFile = "${schedulerTlsCertificateFiles}/Private.key";
          };
        };

        kubelet = {
          enable = true;

          hostname = config.networking.fqdn;
          tlsCertFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
          tlsKeyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;
          address = "0.0.0.0";
          port = 10250;

          healthz = {
            bind = "0.0.0.0";
            port = 10248;
          };

          clusterDomain = config.networking.fqdn;

          kubeconfig = {
            server = config.services.kubernetes.apiserverAddress;

            caFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
            certFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
            keyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;
          };

          clientCaFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;

          containerRuntimeEndpoint = "unix:///run/containerd/containerd.sock";

          registerNode = true;
          unschedulable = false;

          extraOpts = "--fail-swap-on=false";
        };
      };
    };

    systemd = {
      services = {
        kube-addon-manager = {
          environment.KUBECONFIG = config.services.kubernetes.lib.mkKubeConfig "addon-manager" {
            server = config.services.kubernetes.apiserverAddress;

            caFile = config.customOptions.pathsOfTlsCertificateFiles.caCertificate;
            certFile = config.customOptions.pathsOfTlsCertificateFiles.certificate;
            keyFile = config.customOptions.pathsOfTlsCertificateFiles.privateKey;
          };

          preStart = ''
            export KUBECONFIG=${administratorKubeconfig}

            ${pkgs.lib.concatMapStringsSep "\n" (file: ''
              ${config.services.kubernetes.package}/bin/kubectl apply -f ${file}
            '') bootstrapAddonFiles}
          '';

          serviceConfig.PermissionsStartOnly = true;
          wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
        };

        containerd.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
        etcd.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
        flannel.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start

        kube-proxy.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
        kube-apiserver.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
        kube-controller-manager.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
        kube-scheduler.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
        kubelet.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
      };

      targets.kubernetes.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
    };

    environment = {
      systemPackages =
        with pkgs;
        [
          helm-dashboard
          helm-docs
          helmify
          kubectl
          kubectl-doctor
          kubectl-evict-pod
          kubectl-graph
          kubectl-images
          kubectl-ktop
          kubectl-neat
          kubectl-node-shell
          kubectl-tree
          kubectl-validate
          kubectl-view-secret
          kubernetes-helm-wrapped
          kubescape
          kubeshark
          seabird
        ]
        ++ (with pkgs.kubernetes-helmPlugins; [
          helm-diff
          helm-git
          helm-mapkubeapis
          helm-schema
          helm-secrets
        ])
        ++ [
          config.services.kubernetes.package
        ];

      shellAliases = {
        start_kubernetes = "sudo systemctl start containerd.service etcd.service flannel.service kube-proxy.service kube-addon-manager.service kube-apiserver.service kube-controller-manager.service kube-scheduler.service kubelet.service";

        stop_kubernetes = "sudo systemctl stop containerd.service etcd.service flannel.service kube-proxy.service kube-addon-manager.service kube-apiserver.service kube-controller-manager.service kube-scheduler.service kubelet.service";
      };
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs = {
          kubecolor = {
            enable = true;
            package = pkgs.kubecolor;

            enableAlias = true;

            settings = {
              kubectl = pkgs.lib.getExe pkgs.kubectl;
              preset = "dark";
            };
          };

          mcp.servers = {
            mcp-k8s-go = {
              enabled = true;

              command = "${pkgs.mcp-k8s-go}/bin/mcp-k8s-go";
            };
          };
        };

        home = {
          file.".kube/config" = {
            enable = true;
            force = true;

            source = administratorKubeconfig;

            target = ".kube/config";
            executable = false;
          };

          sessionVariables = {
            KUBECONFIG = "$HOME/.kube/config";
          };
        };
      }
    ];
  };
}
