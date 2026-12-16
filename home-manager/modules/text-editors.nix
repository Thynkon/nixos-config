{
  lib,
  pkgs,
  inputs,
  config,
  ...
}:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    sideloadInitLua = true;
    extraPackages = with pkgs; [
      ripgrep
      fd
      gcc
      tree-sitter
      nodejs
    ];
  };
  xdg.configFile."nvim" = {
    recursive = true;
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/.config/nvim/";
  };


  programs = {
    zed-editor = {
      enable = true;
      #package = inputs.zed.packages.${pkgs.stdenv.hostPlatform.system}.default;
      #package = inputs.nixpkgs-stable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.zed-editor;

      # This populates the userSettings "auto_install_extensions"
      extensions = [
        "nix"
        "toml"
        "elixir"
        "make"
      ];

      # Everything inside of these brackets are Zed options
      userSettings = {
        assistant = {
          enabled = false;
        };

        node = {
          path = lib.getExe pkgs.nodejs;
          npm_path = lib.getExe' pkgs.nodejs "npm";
        };

        hour_format = "hour24";
        auto_update = false;

        terminal = {
          alternate_scroll = "off";
          blinking = "off";
          copy_on_select = false;
          dock = "bottom";
          detect_venv = {
            on = {
              directories = [
                ".env"
                "env"
                ".venv"
                "venv"
              ];
              activate_script = "default";
            };
          };
          env = {
            TERM = "alacritty";
          };
          font_family = "FiraCode Nerd Font";
          font_features = null;
          font_size = null;
          line_height = "comfortable";
          option_as_meta = false;
          button = false;
          shell = "system";
          # shell = {
          #   program = "zsh";
          # };
          toolbar = {
            title = true;
          };
          working_directory = "current_project_directory";
        };

        lsp = {
          rust-analyzer = {
            binary = {
              # path = lib.getExe pkgs.rust-analyzer;
              path_lookup = true;
            };
          };

          nix = {
            binary = {
              path_lookup = true;
            };
          };

          elixir-ls = {
            binary = {
              path_lookup = true;
            };
            settings = {
              dialyzerEnabled = true;
            };
          };
        };

        languages = {
          "Elixir" = {
            language_servers = [
              "!lexical"
              "elixir-ls"
              "!next-ls"
            ];
            format_on_save = {
              external = {
                command = "mix";
                arguments = [
                  "format"
                  "--stdin-filename"
                  "{buffer_path}"
                  "-"
                ];
              };
            };
          };

          "HEEX" = {
            language_servers = [
              "!lexical"
              "elixir-ls"
              "!next-ls"
            ];
            format_on_save = {
              external = {
                command = "mix";
                arguments = [
                  "format"
                  "--stdin-filename"
                  "{buffer_path}"
                  "-"
                ];
              };
            };
          };
        };

        vim_mode = true;

        # Tell Zed to use direnv and direnv can use a flake.nix environment
        load_direnv = "shell_hook";
        base_keymap = "VSCode";

        theme = {
          mode = "system";
          light = "One Light";
          dark = "One Dark";
        };

        show_whitespaces = "all";
        ui_font_size = 16;
        buffer_font_size = 16;
      };
    };

    vscodium = {
      enable = true;
      mutableExtensionsDir = false;
      profiles.default = {
        extensions = pkgs.nix4vscode.forOpenVsx [
          "jnoortheen.nix-ide"
          "rust-lang.rust-analyzer"
          "tamasfe.even-better-toml"
          "ExpertLSP.expert"
          "asvetliakov.vscode-neovim"
          "enkia.tokyo-night"
        ];
        userSettings = {
          "editor.fontSize" = 16;
          "editor.renderWhitespace" = "all";
          "editor.fontFamily" = "Lilex";
          "editor.fontLigatures" = true;
          "editor.lineHeight" = 1.618;
          "update.mode" = "none";
          "telemetry.telemetryLevel" = "off";
          "nix.formatterPath" = "nixfmt";
          "workbench.colorTheme" = "Tokyo Night";
          "editor.formatOnSave" = true;
          "editor.hover.enabled" = false;
          "window.zoomLevel" = 1;
          "extensions.experimental.affinity" = {
            "asvetliakov.vscode-neovim" = 1;
          };
          # "vscode-neovim.neovimExecutablePaths.linux" = "/run/current-system/sw/bin/nvim";
          "vscode-neovim.neovimExecutablePaths.linux" = "nvim";
          "vscode-neovim.neovimInitVimPaths.linux" = "/home/thynkon/dotfiles/.config/nvim/init.lua";
        };
      };
    };
  };
  home = {
    sessionVariables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
    packages = with pkgs; [
      rubyPackages.erb-formatter
      luarocks
      markdown-toc
      nixfmt
      prettier
      rubocop
      sqlfluff
    ];
  };
}
