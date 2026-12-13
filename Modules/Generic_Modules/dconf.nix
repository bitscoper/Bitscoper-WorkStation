# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    programs.dconf.enable = true;

    environment.systemPackages = with pkgs; [
      dconf-editor
      dconf2nix
    ];
  };
}
