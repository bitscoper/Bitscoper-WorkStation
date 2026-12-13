# By Abdullah As-Sadeed

{
  ...
}:
{
  _class = "nixos";

  config = {
    services.logrotate = {
      enable = true;

      allowNetworking = true;
      checkConfig = true;
    };
  };
}
