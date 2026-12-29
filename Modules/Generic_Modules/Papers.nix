# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    environment.systemPackages = with pkgs; [
      (papers.override {
        supportNautilus = true;
        withLibsecret = true;
      })
    ];

    xdg.mime.defaultApplications = {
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
