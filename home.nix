{ config, pkgs, pkgs-stable, ... }:

{
  imports = [
    ./modules/tmux
    ./modules/konsole
  ];

  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "fahlevi";
  home.homeDirectory = "/home/fahlevi";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  fonts.fontconfig.enable = true;

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = [
    # # Adds the 'hello' command to your environment. It prints a friendly
    # # "Hello, world!" when run.
    # pkgs.hello

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')~
    pkgs.fastfetch
    pkgs.btop
    pkgs.neovim
    pkgs-stable.lsd

    pkgs.nerd-fonts.jetbrains-mono
    pkgs.nerd-fonts.meslo-lg

    # Go Development Tools
    pkgs-stable.go
    pkgs-stable.gotools

    # Go LSP, Debugger & Linter
    pkgs-stable.gopls
    pkgs-stable.delve
    pkgs-stable.golangci-lint
    pkgs-stable.gofumpt

    pkgs-stable.nodejs
    pkgs-stable.pnpm

    (pkgs-stable.php85.buildEnv {
      extensions = ({ enabled, all }: enabled ++ (with all; [
        redis
        xdebug
      ]));
      extraConfig = ''
        memory_limit = 2G
        max_execution_time = 120
        upload_max_filesize = 1G
        xdebug.mode = debug
        xdebug.start_with_request = yes
        xdebug.client_port = 9003
        xdebug.client_host = 127.0.0.1
      '';
    })
    pkgs-stable.php85Packages.composer
    pkgs-stable.symfony-cli
    pkgs-stable.ddev
    
    pkgs-stable.gcc
    pkgs-stable.gnumake

    (pkgs-stable.lib.lowPrio pkgs-stable.ollama)

    # Compiler & Main Package Manager
    pkgs-stable.rustc
    pkgs-stable.cargo

    # Tools Standard Rust Development
    pkgs-stable.rustfmt
    pkgs-stable.clippy
    pkgs-stable.rust-analyzer

    # Linker
    pkgs-stable.pkg-config

    # LazzyVim
    pkgs.lazygit
    pkgs.tree-sitter
    pkgs.ripgrep
    pkgs.fd
    pkgs.fzf
    pkgs.lua-language-server
    pkgs.stylua
    pkgs.nil
    pkgs.nixfmt

    # pkgs-stable.intelephense
    pkgs-stable.php85Packages.php-cs-fixer

    pkgs-stable.vtsls
    pkgs-stable.vue-language-server
    pkgs-stable.vscode-langservers-extracted
    pkgs-stable.tailwindcss-language-server
    pkgs-stable.prettierd
  ];

  myModules.tmux = {
    enable = true;
    prefix = "C-b";
  };

  myModules.konsole = {
    enable = true;
    schemes = [
      "tokyo-night"
      "nord"
    ];
  };

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/fahlevi/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    # EDITOR = "emacs";
    TERM = "xterm-256color";
    GOPATH = "$HOME/www/go";
    RUST_SRC_PATH = "${pkgs-stable.rust.packages.stable.rustPlatform.rustLibSrc}";
  };

  home.sessionPath = [
    "$HOME/.local/bin"
    "$HOME/www/go/bin"
    "$HOME/.config/composer/vendor/bin"
    "$HOME/.opencode/bin"
    "$HOME/.cargo/bin"
  ];

  home.shellAliases = {
    ls = "lsd";
    nix-switch = "home-manager switch --flake ~/.config/home-manager#fahlevi";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
  };
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    enableInteractive = true;
    enableTransience = true;
    presets = [
      "tokyo-night"
    ];
  };
}
