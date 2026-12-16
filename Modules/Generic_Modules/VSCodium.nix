# By Abdullah As-Sadeed

{
  config,
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    home-manager.sharedModules = [
      {
        _class = "homeManager";

        programs.vscodium = {
          enable = true;
          package = (
            pkgs.vscodium.override {
              useVSCodeRipgrep = false;
            }
          );

          mutableExtensionsDir = true;

          profiles.default = {
            extensions = [
              pkgs.vscode-extensions."13xforever".language-x86-64-assembly
            ]
            ++ (with pkgs.vscode-extensions; [
              aaron-bond.better-comments
              adpyke.codesnap
              adzero.vscode-sievehighlight
              albymor.increment-selection
              alefragnani.bookmarks
              alexisvt.flutter-snippets
              anweber.vscode-httpyac
              bradgashler.htmltagwrap
              chanhx.crabviz
              codezombiech.gitignore
              coolbear.systemd-unit-file
              cweijan.vscode-database-client2
              davidanson.vscode-markdownlint
              davidlday.languagetool-linter
              dbaeumer.vscode-eslint
              dendron.adjust-heading-level
              docker.docker
              dotenv.dotenv-vscode
              ecmel.vscode-html-css
              editorconfig.editorconfig
              esbenp.prettier-vscode
              fabiospampinato.vscode-open-in-github
              foxundermoon.shell-format
              grapecity.gc-excelviewer
              gruntfuggly.todo-tree
              hars.cppsnippets
              hbenl.vscode-test-explorer
              humao.rest-client
              ibm.output-colorizer
              iciclesoft.workspacesort
              iliazeus.vscode-ansi
              inferrinizzard.prettier-sql-vscode
              james-yu.latex-workshop
              jbockle.jbockle-format-files
              jellyedwards.gitsweep
              jnoortheen.nix-ide
              jock.svg
              llvm-org.lldb-vscode
              lokalise.i18n-ally
              ltex-plus.vscode-ltex-plus
              mads-hartmann.bash-ide-vscode
              mathiasfrohlich.kotlin
              mechatroner.rainbow-csv
              mhutchie.git-graph
              mishkinf.goto-next-previous-member
              mkhl.direnv
              moshfeu.compare-folders
              ms-kubernetes-tools.vscode-kubernetes-tools
              njpwerner.autodocstring
              oderwat.indent-rainbow
              pflannery.vscode-versionlens
              platformio.platformio-vscode-ide
              quicktype.quicktype
              rioj7.commandonallfiles
              ryu1kn.partial-diff
              saoudrizwan.claude-dev
              shardulm94.trailing-spaces
              spywhere.guides
              stylelint.vscode-stylelint
              tailscale.vscode-tailscale
              tamasfe.even-better-toml
              tecosaur.latex-utilities
              timonwong.shellcheck
              tyriar.sort-lines
              usernamehw.errorlens
              vincaslt.highlight-matching-tag
              vscjava.vscode-gradle
              wmaurer.change-case
              xaver.clang-format
              xdebug.php-debug
              yy0931.vscode-sqlite3-editor
              yzane.markdown-pdf
              zainchen.json
              zhwu95.riscv
            ])

            ++ (with pkgs.vscode-extensions.bierner; [
              color-info
              docs-view
              emojisense
              github-markdown-preview
              markdown-checkbox
              markdown-emoji
              markdown-mermaid
              markdown-preview-github-styles
            ])

            ++ (with pkgs.vscode-extensions.catppuccin; [
              catppuccin-vsc
              catppuccin-vsc-icons
            ])

            ++ (with pkgs.vscode-extensions.dart-code; [
              dart-code
              flutter
            ])

            ++ (with pkgs.vscode-extensions.formulahendry; [
              auto-close-tag
              auto-rename-tag
            ])

            ++ (with pkgs.vscode-extensions.github; [
              vscode-github-actions
              vscode-pull-request-github
            ])

            ++ (with pkgs.vscode-extensions.graphql; [
              vscode-graphql
              vscode-graphql-syntax
            ])

            ++ (with pkgs.vscode-extensions.llvm-vs-code-extensions; [
              lldb-dap
              vscode-clangd
            ])

            ++ (with pkgs.vscode-extensions.ms-python; [
              black-formatter
              debugpy
              isort
              pylint
              python
              vscode-pylance
              vscode-python-envs
            ])

            ++ (with pkgs.vscode-extensions.ms-vscode; [
              cmake-tools
              hexeditor
              live-server
              makefile-tools
              powershell
              test-adapter-converter
            ])

            ++ (with pkgs.vscode-extensions.ms-vscode-remote; [
              remote-ssh
              remote-ssh-edit
            ])

            ++ (with pkgs.vscode-extensions.redhat; [
              vscode-xml
              vscode-yaml
            ])

            ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
              {
                name = "arb-editor";
                publisher = "Google";
                version = "0.3.0";
                sha256 = "sha256-kIUIwA7YsKu9RD6lAVV2rs+HSnuLhjxcUCjQ8SPJSnc=";
              }

              {
                name = "github-local-actions";
                publisher = "SanjulaGanepola";
                version = "1.2.5";
                sha256 = "sha256-gc3iOB/ibu4YBRdeyE6nmG72RbAsV0WIhiD8x2HNCfY=";
              }

              {
                name = "pubspec-assist";
                publisher = "jeroen-meijer";
                version = "2.4.1";
                sha256 = "sha256-2M7pk2GfwwCcUyvhM20zsscSKphTY7TsPLWX5gRIgGM=";
              }

              {
                name = "unique-lines";
                publisher = "bibhasdn";
                version = "1.0.0";
                sha256 = "sha256-W0ZpZ6+vjkfNfOtekx5NWOFTyxfWAiB0XYcIwHabFPQ=";
              }

              {
                name = "vscode-serial-monitor";
                publisher = "ms-vscode";
                version = "0.13.251128001";
                sha256 = "sha256-eTQcLyF6DMvzDByKLw2KR8PrjVwejsOU60Hew7IOmY8=";
              }

              {
                name = "vscode-sort-json";
                publisher = "richie5um2";
                version = "1.20.0";
                sha256 = "sha256-Jobx5Pf4SYQVR2I4207RSSP9I85qtVY6/2Nvs/Vvi/0=";
              }
            ]
            ++ pkgs.lib.optionals config.nixpkgs.config.allowUnfree (
              with pkgs.vscode-extensions;
              [
                ms-vscode.cpptools
              ]
            );

            enableUpdateCheck = true;
            enableExtensionUpdateCheck = true;

            enableMcpIntegration = config.home-manager.users.normal.programs.mcp.enable;

            mutableUserSettings = true;
            userSettings = {
              "dart.flutterGenerateLocalizationsOnSave" = "all";
              "dart.flutterHotReloadOnSave" = "all";
              "dart.hotReloadOnSave" = "all";
              "dart.openDevTools" = "always";
              "dart.previewFlutterUiGuides" = true;
              "dart.previewHotReloadOnSaveWatcher" = true;

              "database-client.telemetry.usesOnlineServices" = false;

              "debug.console.fontFamily" = config.customOptions.namesOfPreferredFonts.monospace;

              "debugpy.showPythonInlineValues" = true;

              "diffEditor.wordWrap" = "on";

              "direnv.restart.automatic" = true;

              "docker.lsp.telemetry" = "off";

              "chat.editor.fontFamily" = config.customOptions.namesOfPreferredFonts.monospace;
              "chat.editor.wordWrap" = "on";
              "chat.fontFamily" = config.customOptions.namesOfPreferredFonts.sansSerif;
              "chat.viewProgressBadge.enabled" = true;

              "editor.codeLensFontFamily" = config.customOptions.namesOfPreferredFonts.monospace;
              "editor.cursorBlinking" = "phase";
              "editor.cursorSmoothCaretAnimation" = "on";
              "editor.fontFamily" = config.customOptions.namesOfPreferredFonts.monospace;
              "editor.formatOnSave" = true;
              "editor.inertialScroll" = true;
              "editor.inlayHints.fontFamily" = config.customOptions.namesOfPreferredFonts.monospace;
              "editor.inlineSuggest.fontFamily" = config.customOptions.namesOfPreferredFonts.monospace;
              "editor.linkedEditing" = true;
              "editor.renderWhitespace" = "all";
              "editor.smoothScrolling" = true;
              "editor.wordWrap" = "on";
              "editor.wordWrapIndicator" = true;

              "errorLens.fontFamily" = config.customOptions.namesOfPreferredFonts.sansSerif;
              "errorLens.gutterIconSet" = "defaultOutline";

              "git.allowForcePush" = true;
              "git.alwaysShowStagedChangesResourceGroup" = true;
              "git.alwaysSignOff" = true;
              "git.autofetch" = "all";
              "git.autoStash" = true;
              "git.blame.editorDecoration.enabled" = true;
              "git.detectWorktrees" = true;
              "git.diagnosticsCommitHook.enabled" = true;
              "git.enableCommitSigning" = true;
              "git.fetchOnPull" = true;
              "git.inputValidation" = true;
              "git.openRepositoryInParentFolders" = "always";
              "git.pruneOnFetch" = true;
              "git.pullBeforeCheckout" = true;
              "git.rememberPostCommitCommand" = true;
              "git.replaceTagsWhenPull" = true;
              "git.showPushSuccessNotification" = true;
              "git.supportCancellation" = true;
              "git.terminalGitEditor" = true;
              "git.timeline.showUncommitted" = true;

              "github.gitProtocol" = "ssh";

              "githubIssues.alwaysPromptForNewIssueRepo" = true;

              "gradle.showStoppedDaemons" = true;

              "isort.check" = true;

              "latex-workshop.showContextMenu" = true;

              "makefile.alwaysPostConfigure" = true;
              "makefile.alwaysPreConfigure" = true;

              "markdown-checkboxes.label" = true;

              "markdown.preview.fontFamily" = config.customOptions.namesOfPreferredFonts.sansSerif;

              "nix.enableLanguageServer" = true;
              "nix.formatterPath" = "nixfmt";
              "nix.serverPath" = "nixd";

              "notebook.formatOnSave.enabled" = true;
              "notebook.markup.fontFamily" = config.customOptions.namesOfPreferredFonts.sansSerif;
              "notebook.output.fontFamily" = config.customOptions.namesOfPreferredFonts.monospace;
              "notebook.output.wordWrap" = true;

              "partialDiff.enableTelemetry" = false;

              "platformio-ide.activateProjectOnTextEditorChange" = true;
              "platformio-ide.autoPreloadEnvTasks" = true;

              "python.analysis.formatOnTypeStyle" = "black";

              "redhat.telemetry.enabled" = false;

              "rest-client.enableTelemetry" = false;
              "rest-client.fontFamily" = config.customOptions.namesOfPreferredFonts.monospace;

              "scm.graph.badges" = "all";
              "scm.inputFontFamily" = config.customOptions.namesOfPreferredFonts.sansSerif;
              "scm.providerCountBadge" = "visible";

              "todo-tree.general.showActivityBarBadge" = true;

              "telemetry.feedback.enabled" = false;

              "terminal.external.linuxExec" = config.customOptions.nameOfExecutableOfTerminalEmulator;
              "terminal.integrated.cursorStyle" = "line";
              "terminal.integrated.enableImages" = true;
              "terminal.integrated.enablePersistentSessions" = false;
              "terminal.integrated.fontFamily" = config.customOptions.namesOfPreferredFonts.monospace;
              "terminal.integrated.gpuAcceleration" = "on";
              "terminal.integrated.initialHint" = false;
              "terminal.integrated.smoothScrolling" = true;
              "terminal.integrated.stickyScroll.enabled" = false;

              "vscode-kubernetes.log-viewer.autorun" = true;
              "vscode-kubernetes.log-viewer.wrap" = true;

              "window.menuBarVisibility" = "visible";

              "workbench.activityBar.experimental.fontFamily" =
                config.customOptions.namesOfPreferredFonts.sansSerif;
              "workbench.bottomPane.experimental.fontFamily" =
                config.customOptions.namesOfPreferredFonts.sansSerif;
              "workbench.colorTheme" = "Catppuccin Mocha";
              "workbench.editor.wrapTabs" = true;
              "workbench.experimental.fontFamily" = config.customOptions.namesOfPreferredFonts.sansSerif;
              "workbench.experimental.modernUI" = true;
              "workbench.iconTheme" = "catppuccin-mocha";
              "workbench.preferredDarkColorTheme" = "Catppuccin Mocha";
              "workbench.reduceMotion" = "off";
              "workbench.sideBar.experimental.fontFamily" = config.customOptions.namesOfPreferredFonts.sansSerif;
              "workbench.startupEditor" = "none";
              "workbench.statusBar.experimental.fontFamily" =
                config.customOptions.namesOfPreferredFonts.sansSerif;
              "workbench.tabs.experimental.fontFamily" = config.customOptions.namesOfPreferredFonts.sansSerif;
            };
          };
        };

        catppuccin.vscodium.profiles.default.enable = false;

        wayland.windowManager.hyprland.settings.bind = [
          {
            _args = [
              "SUPER + E"
              (pkgs.lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"uwsm-app -- codium.desktop\")")
            ];
          }
        ];
      }
    ];

    services.udev.packages = with pkgs; [
      platformio-core
    ];

    environment.systemPackages =
      with pkgs;
      [
        editorconfig-checker
        gcc
        kotlin
        mermaid-cli
        nixd
        nixfmt
        platformio
        prettier
        ripgrep
        shellcheck
        shfmt
        sql-formatter
        stylelint
      ]
      ++ (with pkgs.texlivePackages; [
        latexindent
        latexmk
      ]);

    xdg.mime.defaultApplications = {
      "application/gml+xml" = "codium.desktop";
      "application/rdf+xml" = "codium.desktop";
      "application/rss+xml" = "codium.desktop";
      "application/x-zerosize" = "codium.desktop";
      "application/xhtml+xml" = "codium.desktop";
      "application/xhtml_xml" = "codium.desktop";
      "application/xml" = "codium.desktop";

      "text/*" = "codium.desktop";
    };

    users.users.normal.extraGroups = [
      "dialout"
      "plugdev"
      "tty"
      "uucp"
    ];
  };
}
