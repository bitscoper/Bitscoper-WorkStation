# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  config = {
    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.mcp = {
          enable = true;

          servers = {
            codebase-memory-mcp = {
              enabled = true;

              command = "${pkgs.codebase-memory-mcp}/bin/codebase-memory-mcp";
            };

            context-mode = {
              enabled = true;

              command = "${pkgs.context-mode}/bin/context-mode";
            };

            crw-mcp = {
              enabled = true;

              command = "${pkgs.fastcrw}/bin/crw-mcp";
            };

            firefox-devtools-mcp = {
              enabled = true;

              command = "${pkgs.firefox-devtools-mcp}/bin/firefox-devtools-mcp";
              args = [
                "--firefox-path"
                "${pkgs.firefox-devedition}/bin/firefox-devedition"
                "--tool-preset"
                "developer"
              ];
            };

            markitdown-mcp = {
              enabled = true;

              command = "${pkgs.markitdown-mcp}/bin/markitdown-mcp";
            };

            mcp-k8s-go = {
              enabled = true;

              command = "${pkgs.mcp-k8s-go}/bin/mcp-k8s-go";
            };

            mcp-nixos = {
              enabled = true;

              command = "${pkgs.mcp-nixos}/bin/mcp-nixos";
            };

            mcp-server-fetch = {
              enabled = true;

              command = "${pkgs.mcp-server-fetch}/bin/mcp-server-fetch";
            };

            mcp-server-git = {
              enabled = true;

              command = "${pkgs.mcp-server-git}/bin/mcp-server-git";
            };

            mcp-server-sequential-thinking = {
              enabled = true;

              command = "${pkgs.mcp-server-sequential-thinking}/bin/mcp-server-sequential-thinking";
            };

            mcp-server-time = {
              enabled = true;

              command = "${pkgs.mcp-server-time}/bin/mcp-server-time";
            };

            open-websearch = {
              enabled = true;

              command = "${pkgs.open-websearch}/bin/open-websearch";
              env = {
                MODE = "stdio";
                DEFAULT_SEARCH_ENGINE = "duckduckgo";
              };
            };
          };
        };
      }
    ];

    environment.systemPackages = with pkgs; [
      codebase-memory-mcp
      context-mode
      fastcrw
      firefox-devtools-mcp
      markitdown
      markitdown-mcp
      mcp-k8s-go
      mcp-nixos
      mcp-server-fetch
      mcp-server-git
      mcp-server-sequential-thinking
      mcp-server-time
      open-websearch
    ];
  };
}
