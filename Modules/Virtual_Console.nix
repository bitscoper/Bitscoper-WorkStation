# By Abdullah As-Sadeed

{
  config,
  ...
}:
{
  config = {
    console = {
      enable = true;

      keyMap = "us";
      useXkbConfig = config.programs.hyprland.xwayland.enable;

      earlySetup = true;
    };

    boot.consoleLogLevel = 4; # 4 = KERN_WARNING

    catppuccin.tty = {
      enable = config.console.enable;

      flavor = config.catppuccin.flavor;
    };
  };
}
