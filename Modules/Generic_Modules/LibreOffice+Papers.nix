# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    environment.systemPackages = with pkgs; [
      libreoffice # To Use the GTK Theme: Tools > "Options..." > LibreOffice > Appearance > "LibreOffice Themes" > Uncheck "Enable application theming"

      (papers.override {
        supportNautilus = true;
        withLibsecret = true;
      })
    ];

    xdg.mime.defaultApplications = {
      "application/msword" = "writer.desktop";
      "application/vnd.oasis.opendocument.text" = "writer.desktop";
      "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = "writer.desktop";
      "application/vnd.openxmlformats-officedocument.wordprocessingml.template" = "writer.desktop";

      "application/vnd.ms-excel" = "calc.desktop";
      "application/vnd.oasis.opendocument.spreadsheet" = "calc.desktop";
      "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = "calc.desktop";
      "application/vnd.openxmlformats-officedocument.spreadsheetml.template" = "calc.desktop";

      "application/vnd.ms-powerpoint" = "impress.desktop";
      "application/vnd.oasis.opendocument.presentation" = "impress.desktop";
      "application/vnd.openxmlformats-officedocument.presentationml.presentation" = "impress.desktop";
      "application/vnd.openxmlformats-officedocument.presentationml.template" = "impress.desktop";

      "application/illustrator" = "org.gnome.Papers.desktop";
      "application/oxps" = "org.gnome.Papers.desktop";
      "application/pdf" = "org.gnome.Papers.desktop";
      "application/postscript" = "org.gnome.Papers.desktop";
      "application/vnd.comicbook-rar" = "org.gnome.Papers.desktop";
      "application/vnd.comicbook+zip" = "org.gnome.Papers.desktop";
      "application/vnd.ms-xpsdocument" = "org.gnome.Papers.desktop";
      "application/x-bzdvi" = "org.gnome.Papers.desktop";
      "application/x-bzpdf" = "org.gnome.Papers.desktop";
      "application/x-bzpostscript" = "org.gnome.Papers.desktop";
      "application/x-cb7" = "org.gnome.Papers.desktop";
      "application/x-cbr" = "org.gnome.Papers.desktop";
      "application/x-cbt" = "org.gnome.Papers.desktop";
      "application/x-cbz" = "org.gnome.Papers.desktop";
      "application/x-dvi" = "org.gnome.Papers.desktop";
      "application/x-ext-cb7" = "org.gnome.Papers.desktop";
      "application/x-ext-cbr" = "org.gnome.Papers.desktop";
      "application/x-ext-cbt" = "org.gnome.Papers.desktop";
      "application/x-ext-cbz" = "org.gnome.Papers.desktop";
      "application/x-ext-djv" = "org.gnome.Papers.desktop";
      "application/x-ext-djvu" = "org.gnome.Papers.desktop";
      "application/x-ext-dvi" = "org.gnome.Papers.desktop";
      "application/x-ext-eps" = "org.gnome.Papers.desktop";
      "application/x-ext-pdf" = "org.gnome.Papers.desktop";
      "application/x-ext-ps" = "org.gnome.Papers.desktop";
      "application/x-gzdvi" = "org.gnome.Papers.desktop";
      "application/x-gzpdf" = "org.gnome.Papers.desktop";
      "application/x-gzpostscript" = "org.gnome.Papers.desktop";
      "application/x-xzpdf" = "org.gnome.Papers.desktop";
    };
  };
}
