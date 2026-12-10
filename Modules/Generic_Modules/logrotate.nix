# By Abdullah As-Sadeed

{
  ...
}:
{
  config = {
    services.logrotate = {
      enable = true;

      allowNetworking = true;
      checkConfig = true;
    };
  };
}
