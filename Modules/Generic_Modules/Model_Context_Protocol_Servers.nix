# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.mcp = {
          enable = true;

          servers = {
            codebase-memory-mcp = {
              enabled = true;

              command = pkgs.lib.getExe pkgs.codebase-memory-mcp;
            };

            crw-mcp = {
              enabled = true;

              command = pkgs.lib.getExe' pkgs.fastcrw "crw-mcp";
            };

            firefox-devtools-mcp = {
              enabled = true;

              command = pkgs.lib.getExe pkgs.firefox-devtools-mcp;
              args = [
                "--firefox-path"
                (pkgs.lib.getExe pkgs.firefox-devedition)
                "--tool-preset"
                "developer"
              ];
            };

            # markitdown-mcp = {
            #   enabled = true;

            #   command = pkgs.lib.getExe pkgs.markitdown-mcp;
            # }; # FIXME: Build Failure

            mcp-k8s-go = {
              enabled = true;

              command = pkgs.lib.getExe pkgs.mcp-k8s-go;
            };

            mcp-nixos = {
              enabled = true;

              command = pkgs.lib.getExe pkgs.mcp-nixos;
            };

            mcp-server-fetch = {
              enabled = true;

              command = pkgs.lib.getExe pkgs.mcp-server-fetch;
            };

            mcp-server-git = {
              enabled = true;

              command = pkgs.lib.getExe pkgs.mcp-server-git;
            };

            mcp-server-sequential-thinking = {
              enabled = true;

              command = pkgs.lib.getExe pkgs.mcp-server-sequential-thinking;
            };

            mcp-server-time = {
              enabled = true;

              command = pkgs.lib.getExe pkgs.mcp-server-time;
            };

            open-websearch = {
              enabled = true;

              command = pkgs.lib.getExe pkgs.open-websearch;
              env = {
                MODE = "stdio";
                DEFAULT_SEARCH_ENGINE = "duckduckgo";
              };
            };

            thunderbird-mcp = {
              enabled = true;

              command = pkgs.lib.getExe pkgs.thunderbird-mcp;
            };
          };
        };
      }
    ];

    environment.systemPackages = with pkgs; [
      # markitdown-mcp # FIXME: Build Failure
      codebase-memory-mcp
      fastcrw
      firefox-devtools-mcp
      markitdown
      mcp-k8s-go
      mcp-nixos
      mcp-server-fetch
      mcp-server-git
      mcp-server-sequential-thinking
      mcp-server-time
      open-websearch
      thunderbird-mcp
    ];
  };
}
