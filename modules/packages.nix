{ inputs, ... }:
{
  flake.nixosModules.packages =
    { pkgs, ... }:
    {
      nixpkgs.overlays = [
        (final: prev: {
          pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
            (python-final: python-prev: {
              pykeepass = python-prev.pykeepass.overridePythonAttrs (_: {
                doCheck = false;
              });
            })
          ];
        })
      ];

      environment.systemPackages = with pkgs; [
        # --- Shells & CLI -----------------------------------------------------
        bat
        carapace
        chafa
        fastfetch
        fd
        figlet
        file
        fzf
        jdupes
        gdu
        lsd
        pay-respects
        ripgrep
        sl
        starship
        tealdeer
        stable.television
        trash-cli
        w3m
        wget
        wgetpaste
        yazi
        zoxide

        # --- Dev & Toolchains -------------------------------------------------
        bash-language-server # bashls
        cargo
        direnv
        dprint
        fish-lsp # fish_lsp
        gcc
        gh
        git-crypt
        git-lfs
        gitFull
        gitingest
        gnumake
        go
        jjui
        jq
        jujutsu
        julia-bin
        just
        just-formatter
        just-lsp
        lazygit
        lua-language-server # lua_ls
        luajitPackages.tree-sitter-cli
        luarocks
        marksman # marksman (includes its own .NET/ICU deps)
        neovim
        nix-direnv
        nixd
        nixfmt
        nodejs
        phpPackages.composer
        pnpm
        python3
        python3Packages.pynvim
        ruby
        ruff
        rustc
        shellcheck # bash linter (used by bashls)
        shfmt
        stable.devenv
        stow
        stylua # lua formatter (used by conform.nvim)
        tack
        tea
        tombi # toml LSP/formatter
        unzip
        uv
        vim
        vscode-langservers-extracted # jsonls (provides vscode-json-language-server)
        yaml-language-server # yamlls for neovim

        # --- Desktop, Wayland & Network TUI -----------------------------------
        bluetui
        ddcui
        ddcutil
        ddcutil-service
        impala # For connecting to wifi networks
        kitty
        libnotify
        lxmenu-data
        shared-mime-info
        speedtest-cli
        wl-clipboard
        xdg-terminal-exec
        xdg-user-dirs
        xdg-user-dirs-gtk

        # --- Browsers, Chat, Mail --------------------------------------------
        aerc
        equibop
        firefox
        iamb
        qutebrowser
        weechat

        # ---- Tasks , Agenda and Notes -----------------------------------
        stable.taskwarrior3 # taskwarrior cli
        taskwarrior-tui # taskwarrior TUI
        zk # Zettelkasten Notes system

        # ---- RSS and News
        eilmeldung # Used with miniflux as the backend

        # --- Media & Documents ------------------------------------------------
        aria2 # Aria2
        beets # Tag your music
        python3Packages.aria2p # Aria2 TUI
        atomicparsley
        cava
        ffmpeg-full # for ffmpeg and ffprobe commands
        gelasio
        hunspell
        hunspellDicts.en_US
        imagemagick
        libreoffice
        mpc # CLI interface for mpd
        mpd # Music Player daemon
        mpd-mpris # For the media keys
        (mpv.override {
          mpv-unwrapped = pkgs.mpv-unwrapped.override {
            ffmpeg = pkgs.ffmpeg-full;
            bluraySupport = false;
            x11Support = false;
            waylandSupport = true;
            vdpauSupport = false;
          };
          scripts = with pkgs.mpvScripts; [
            autoload
            eisa01.smartskip
            uosc
            sponsorblock
            thumbfast
            mpris
          ];
        })
        pandoc
        pinta
        python3Packages.mutagen # Handle metadata
        resvg
        rmpc
        swayimg
        timr-tui
        typst # For typst backend engine for pdf files
        wiremix
        yt-dlp
        zathura

        # --- System, Disks & Android ------------------------------------------
        android-tools
        bottom
        btop
        caligula
        htop
        ntfsprogs
        scrcpy

        # --- Theming & Icons --------------------------------------------------
        adw-gtk3
        bibata-cursors
        glib
        (gruvbox-plus-icons.override { folder-color = "purple"; })
        gsettings-desktop-schemas
        kdePackages.qt6ct
        libsForQt5.qt5ct
        nwg-look
        papirus-icon-theme

        # --- Secrets & Nix Tooling --------------------------------------------
        nix-auth
        nix-output-monitor
        nix-search-tv
        nix-your-shell
        gopass # A better pass alternative
        libsecret # For the secret-tool command
        pinentry-egui
        seahorse
      ];

      # NixOS-specific environment variables only; general vars live in dotfiles.
      environment.sessionVariables = {
        NIXOS_OZONE_WL = "1";
      };

      programs = {
        nix-ld.enable = true;
        appimage = {
          enable = true;
          binfmt = true;
        };
        # Java Programming Environment
        java = {
          enable = true;
          binfmt = true;
        };
        npm.enable = true; # enable the npm package manager

        bash = {
          enable = true;
          completion.enable = true;
        };
        fish = {
          enable = true;
          vendor = {
            functions.enable = true;
            completions.enable = true;
            config.enable = true;
          };
        };
      };

      # Mandoc instead of man-db
      documentation = {
        info.enable = false;
        man = {
          mandoc.enable = true;
          man-db.enable = false;
        };
      };

      # Locate service for locate commands
      # uses plocate by default
      services.locate = {
        enable = true;
      };

      xdg.terminal-exec = {
        enable = true;
        settings.default = [ "kitty.desktop" ];
      };

      environment = {
        pathsToLink = [
          "/share/bash-completion" # bash completion
          "/share/nix-direnv" # Sourced from the shell
        ];
        shellAliases = {
          ls = null;
          ll = null;
          l = null;
        };
      };

      security.sudo = {
        enable = true;
        execWheelOnly = true;
        package = pkgs.sudo.override { withInsults = true; };
        extraConfig = ''
          Defaults pwfeedback
        '';
      };
    };
}
