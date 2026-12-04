# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    programs.dconf.enable = true;

    environment.systemPackages = with pkgs; [
      dconf-editor
      dconf2nix
    ];
  };
}
