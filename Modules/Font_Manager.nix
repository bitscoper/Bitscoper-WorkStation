# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    environment.systemPackages = with pkgs; [
      font-manager
    ];

    xdg.mime.defaultApplications = {
      "application/vnd.ms-opentype" = "com.github.FontManager.FontViewer.desktop";
      "application/x-font-otf" = "com.github.FontManager.FontViewer.desktop";
      "application/x-font-ttf" = "com.github.FontManager.FontViewer.desktop";

      "font/*" = "com.github.FontManager.FontViewer.desktop";
    };
  };
}
