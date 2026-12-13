# By Abdullah As-Sadeed

{
  config,
  ...
}:
{
  _class = "nixos";

  config = {
    services = {
      systembus-notify.enable = true;

      smartd = {
        enable = true;

        autodetect = true;

        notifications = {
          mail.enable = false;
          systembus-notify.enable = config.services.systembus-notify.enable;
          test = false;
          wall.enable = true;
        };
      };
    };
  };
}
