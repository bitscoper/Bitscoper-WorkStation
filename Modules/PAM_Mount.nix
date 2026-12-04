# By Abdullah As-Sadeed

{
  ...
}:
{
  config = {
    security.pam.mount = {
      enable = true;

      createMountPoints = true;
      removeCreatedMountPoints = true;

      logoutHup = true;
      logoutTerm = false;
      logoutKill = false;

      logoutWait = 0;
    };
  };
}
