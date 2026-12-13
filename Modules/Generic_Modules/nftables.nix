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
      firewall = {
        enable = true;
        backend = "nftables";
        package = (
          pkgs.nftables.override {
            withDebugSymbols = config.environment.enableDebugInfo;
            withXtables = true;
          }
        );

        autoLoadConntrackHelpers = false;

        filterForward = false;
        checkReversePath = "loose";
        allowPing = true;
        rejectPackets = false;

        logRefusedConnections = false;
        logReversePathDrops = false;
        logRefusedPackets = false;
        logRefusedUnicastsOnly = true;
      };

      nftables = {
        enable = true;

        checkRuleset = true;
        flushRuleset = false;
      };
    };
  };
}
