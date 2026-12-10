# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    services.udisks2 = {
      enable = true;
      package = pkgs.udisks;

      mountOnMedia = false;
    };
  };
}
