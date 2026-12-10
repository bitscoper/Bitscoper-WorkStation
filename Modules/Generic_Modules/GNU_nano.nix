# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    programs.nano = {
      package = (
        pkgs.nano.override {
          enableNls = true;
        }
      );

      syntaxHighlight = true;

      nanorc = ''
        set linenumbers
        set indicator
        set softwrap
        set autoindent
      '';
    };
  };
}
