# By Abdullah As-Sadeed

{
  ...
}:
{
  _class = "nixos";

  config = {
    services.smartd = {
      enable = true;

      autodetect = true;

      notifications = {
        mail.enable = false;
        systembus-notify.enable = false;
        test = false;
        wall.enable = true;
      };
    };
  };
}
