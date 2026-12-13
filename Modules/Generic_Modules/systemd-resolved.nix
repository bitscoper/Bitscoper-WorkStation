# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    networking = {
      nameservers = pkgs.lib.mkForce [
        # https://adguard-dns.io/en/public-dns.html
        "94.140.14.15#family.adguard-dns.com"
        "2a10:50c0::bad1:ff#family.adguard-dns.com"
        "94.140.15.16#family.adguard-dns.com"
        "2a10:50c0::bad2:ff#family.adguard-dns.com"
      ];

      networkmanager.dns = "systemd-resolved";

      nftables.tables =
        let
          nameserverIPs = pkgs.lib.unique (
            map (nameserver: builtins.head (pkgs.lib.splitString "#" nameserver)) config.networking.nameservers
          );

          ipv4Nameservers = pkgs.lib.filter (ip: !(pkgs.lib.hasInfix ":" ip)) nameserverIPs;
          ipv6Nameservers = pkgs.lib.filter (ip: pkgs.lib.hasInfix ":" ip) nameserverIPs;

          ipv4Set = pkgs.lib.concatStringsSep ",\n            " ipv4Nameservers;
          ipv6Set = pkgs.lib.concatStringsSep ",\n            " ipv6Nameservers;
        in
        {
          dns-egress-guard = {
            family = "inet";

            content = ''
              chain output {
                type filter hook output priority filter; policy accept;

                oifname "lo" accept

                ${pkgs.lib.optionalString (ipv4Nameservers != [ ]) ''
                  ip daddr {
                    ${ipv4Set}
                  } tcp dport 853 accept
                ''}

                ${pkgs.lib.optionalString (ipv6Nameservers != [ ]) ''
                  ip6 daddr {
                    ${ipv6Set}
                  } tcp dport 853 accept
                ''}

                udp dport { 53, 853 } counter drop
                tcp dport { 53, 853 } counter drop
              }
            '';
          };
        };
    }; # sudo nft list table inet dns-egress-guard

    services.resolved = {
      enable = true;

      settings.Resolve = {
        DNSSEC = true;
        DNSOverTLS = true;

        LLMNR = false;
        MulticastDNS = false;

        DNS = pkgs.lib.mkForce config.networking.nameservers;
        FallbackDNS = pkgs.lib.mkForce [ ];

        Domains = [
          "~."
        ];
      };
    };

    system.activationScripts.makeNetworkmanagerIgnoreAutoDns = ''
      set -euo pipefail

      if ${pkgs.lib.getExe' config.networking.networkmanager.package "nmcli"} general status >/dev/null 2>&1; then
        while IFS= read -r uuid; do
          [ -n "$uuid" ] || continue
          ${pkgs.lib.getExe' config.networking.networkmanager.package "nmcli"} connection modify uuid "$uuid" ipv4.ignore-auto-dns yes ipv6.ignore-auto-dns yes
        done < <(
          ${pkgs.lib.getExe' config.networking.networkmanager.package "nmcli"} -t -f UUID connection show
        )
      fi
    '';

    programs.firefox.policies = {
      DNSOverHTTPS = {
        Enabled = false;
        Locked = true;
      };

      Preferences = {
        "network.dns.disablePrefetch" = {
          Value = true;
          Status = "locked";
        };

        "network.dns.disablePrefetchFromHTTPS" = {
          Value = true;
          Status = "locked";
        };
      };

      Proxy = {
        Mode = "none";
        Locked = true;
      };
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.chromium.commandLineArgs = [
          "--disable-async-dns"
          "--disable-features=DnsOverHttps"
        ];
      }
    ];

    environment.systemPackages = with pkgs; [
      knot-dns # kdig
    ];
  };
}
