# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    environment.systemPackages = with pkgs; [
      act
      actionlint
      cloneit
      codeowners
      gh
      gh-contribs
      gh-skyline
      gh2md
      ghatm
      ghrepo-stats
      github-backup
      github-changelog-generator
      github-distributed-owners
      zizmor
    ];
  };
}
