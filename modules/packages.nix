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
        fastfetch
        fd
        figlet
        file
        fzf
        jdupes
        gdu
        pay-respects
        ripgrep
        sl
        tealdeer
        trash-cli
        wget
        wgetpaste
        zoxide

        # --- Dev & Toolchains -------------------------------------------------
        bash-language-server # bashls
        cargo
        direnv
        dprint
        gcc
        gh
        git-crypt
        git-lfs
        gitFull
        gitingest
        gnumake
        go
        jq
        jujutsu
        julia-bin
        just
        just-formatter
        just-lsp
        keep-sorted # Language agnostic formatter
        lua-language-server # lua_ls
        luajitPackages.tree-sitter-cli
        luarocks
        marksman # marksman (includes its own .NET/ICU deps)
        nix-direnv
        nixd
        nixfmt
        nodejs
        phpPackages.composer
        pnpm
        python3
        ruby
        ruff # Python linting support
        rustc
        shellcheck # bash linter (used by bashls)
        shfmt
        stable.devenv
        statix # Linting for Nix
        stow
        stylua # lua formatter
        tack
        tea
        tombi # toml LSP/formatter
        treefmt # A formatter used by many projects
        ty # Python LSP server built in Rust
        unzip
        uv # Python tooling/dev environment package manager
        vim
        vscode-langservers-extracted # jsonls (provides vscode-json-language-server)
        yaml-language-server # yamlls

        # --- Desktop, Wayland & Network TUI -----------------------------------
        bluetui
        ddcui
        ddcutil
        ddcutil-service
        impala # For connecting to wifi networks
        libnotify
        lxmenu-data
        openssl # For openssl commands
        shared-mime-info
        speedtest-cli
        wl-clipboard
        xdg-terminal-exec
        xdg-user-dirs
        xdg-user-dirs-gtk
        foot # Terminal emulator

        # --- Browsers, Chat, Mail --------------------------------------------
        equibop
        firefox
        nyxt

        # --- Media & Documents ------------------------------------------------
        aria2 # Aria2
        beets # Tag your music
        atomicparsley
        cava
        ffmpeg-full # for ffmpeg and ffprobe commands
        gelasio
        hunspell
        hunspellDicts.en_US
        imagemagick
        libreoffice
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
        swayimg
        tinymist # LSP for typst
        typst # For typst backend engine for pdf files
        websocat # For tinymist preview
        wiremix
        yt-dlp
        zathura

        # --- System, Disks & Android ------------------------------------------
        android-tools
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
      services = {
        locate = {
          enable = true;
        };

        emacs = {
          enable = true;
          package =
            with pkgs;
            ((emacsPackagesFor emacs-pgtk).emacsWithPackages (epkgs: [
              epkgs.vterm
              epkgs.jinx
            ]));
        };

        # Enables http://<your-hostname>.local:10222 on the same Wi-Fi network
        avahi = {
          enable = true;
          nssmdns4 = true;
          settings.publish = {
            disable-publishing = false;
            publish-addresses = true;
          };
        };
      };

      xdg.terminal-exec = {
        enable = true;
        settings.default = [ "footserver.desktop" ];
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
