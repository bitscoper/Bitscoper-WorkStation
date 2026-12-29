# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    programs.bash = {
      vteIntegration = true;

      completion = {
        enable = true;
        package = pkgs.bash-completion;
      };

      enableLsColors = true;

      undistractMe = {
        enable = true;
        playSound = true;
      };
    };

    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.bash = {
          enable = true;
          package = pkgs.bashInteractive;

          enableVteIntegration = config.programs.bash.vteIntegration;
          enableCompletion = config.programs.bash.completion.enable;

          shellOptions = [
            "-extdebug"
            "autocd"
            "checkhash"
            "checkjobs"
            "checkwinsize"
            "cmdhist"
            "dotglob"
            "extglob"
            "globstar"
            "gnu_errfmt"
            "histappend"
            "lithist"
          ];

          sessionVariables = {
            HISTTIMEFORMAT = "%F %T ";
          };

          shellAliases = config.programs.bash.shellAliases;

          initExtra = ''
            if [[ $- == *i* ]]; then
              export PS1="''${PS1#$'\n'}"
              export PS1="''${PS1#\\n}"

              export RPS1='\e[38;2;69;71;90m \T\e[0m'

              export PROMPT_RULER=$'\e[38;2;69;71;90m─\e[0m'

              _restore_prompt_ruler() {
                if [[ -n "$_SKIP_RULER" ]]; then
                  unset _SKIP_RULER
                else
                  export PROMPT_RULER=$'\e[38;2;69;71;90m─\e[0m'
                fi
              }

              export PROMPT_COMMAND="history -a; _restore_prompt_ruler"

              enable -f ${pkgs.flyline}/lib/libflyline.so flyline

              flyline set-cursor --backend terminal
              printf '\e[5 q'

              clear() {
                command clear "$@"
                unset PROMPT_RULER
                _SKIP_RULER=1
              }
            fi

            export TERM=xterm-256color
          '';
        };
      }
    ];

    environment = {
      systemPackages = with pkgs; [
        flyline
      ];

      shells = [
        config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".programs.bash.package
      ];
    };

    users.defaultUserShell =
      config.home-manager.users."${config.customOptions.usernameOfTheNormalUser}".programs.bash.package;
  };
}
