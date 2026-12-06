# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  config = {
    networking = {
      nameservers = pkgs.lib.mkForce [
        # https://developers.cloudflare.com/1.1.1.1/setup/#1111-for-families
        "1.1.1.3#family.cloudflare-dns.com"
        "2606:4700:4700::1113#family.cloudflare-dns.com"
        "1.0.0.3#family.cloudflare-dns.com"
        "2606:4700:4700::1003#family.cloudflare-dns.com"

        # https://cleanbrowsing.org/setup
        "185.228.168.168#family-filter-dns.cleanbrowsing.org"
        "2a0d:2a00:1::#family-filter-dns.cleanbrowsing.org"
        "185.228.169.168#family-filter-dns.cleanbrowsing.org"
        "2a0d:2a00:2::#family-filter-dns.cleanbrowsing.org"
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
        FallbackDNS = pkgs.lib.mkForce config.networking.nameservers;

        Domains = [
          "~."
        ];
      };
    };

    system.activationScripts.makeNetworkmanagerIgnoreAutoDns = ''
      set -euo pipefail

      if ${config.networking.networkmanager.package}/bin/nmcli general status >/dev/null 2>&1; then
        while IFS= read -r uuid; do
          [ -n "$uuid" ] || continue
          ${config.networking.networkmanager.package}/bin/nmcli connection modify uuid "$uuid" ipv4.ignore-auto-dns yes ipv6.ignore-auto-dns yes
        done < <(
          ${config.networking.networkmanager.package}/bin/nmcli -t -f UUID connection show
        )
      fi
    '';

    environment.systemPackages = with pkgs; [
      dig
    ];
  };
}
