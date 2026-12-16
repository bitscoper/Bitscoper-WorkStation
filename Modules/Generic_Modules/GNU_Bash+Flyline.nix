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
            _short_pwd() {
              local p="''${PWD/#$HOME/\~}"
              if [[ "$p" == "~" || "$p" == "/" ]]; then
                printf "%s" "$p"
              else
                awk -F/ '{for(i=1;i<NF;i++) printf "%s/", substr($i,1,1); print $NF}' <<< "$p"
              fi
            }

            if [[ -n "$SSH_CONNECTION" || -n "$SSH_CLIENT" || -n "$SSH_TTY" ]]; then
              PS1='\[\e[01;32m\]\u@\h\[\e[00m\]:\[\e[01;34m\]\w\[\e[00m\] \$ '
            else
              PS1='\[\e[01;34m\]$(_short_pwd)\[\e[00m\] \$ '
            fi

            export PROMPT_RULER=$'\e[38;2;69;71;90m─\e[0m'

            _restore_ruler() {
              if [[ -n "$_SKIP_RULER" ]]; then
                unset _SKIP_RULER
              else
                export PROMPT_RULER=$'\e[38;2;69;71;90m─\e[0m'
              fi
            }

            export PROMPT_COMMAND="history -a; _restore_ruler"

            enable -f ${pkgs.flyline}/lib/libflyline.so flyline

            flyline set-cursor --backend terminal
            printf '\e[5 q'

            clear() {
              command clear "$@"
              unset PROMPT_RULER
              _SKIP_RULER=1
            }
          '';
        };
      }
    ];

    environment = {
      systemPackages = with pkgs; [
        flyline
      ];

      shells = [
        config.home-manager.users.normal.programs.bash.package
      ];
    };

    users.defaultUserShell = config.home-manager.users.normal.programs.bash.package;
  };
}
