# By Abdullah As-Sadeed

{
  config,
  ...
}:
{
  config = {
    users = {
      manageLingering = true;

      enforceIdUniqueness = true;
      mutableUsers = true;

      users = {
        root = {
          enable = true;

          isSystemUser = true;
          isNormalUser = false;
          createHome = true;

          linger = false;
        };

        normal = {
          enable = true;

          isSystemUser = false;
          isNormalUser = true;
          createHome = true;

          extraGroups = [
            "wheel"
          ];

          linger = false;

          useDefaultShell = true;
        };
      };

      motd = "Welcome to ${config.networking.fqdn}";
    };

    home-manager.users = {
      root = { }; # Enables
      normal = { }; # Enables
    };
  };
}
