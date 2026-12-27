let
  commonKeymap = "caps:swapescape";
in
{
  flake.nixosModules.keymap = {
    # Keymap in X11 / Wayland compositors
    services.xserver.xkb = {
      layout = "us";
      variant = "colemak_dh";
      options = commonKeymap;
    };

    # Console keymap
    console.keyMap = "mod-dh-ansi-us";

    programs.dconf = {
      enable = true;
      profiles.user.databases = [
        {
          settings = {
            "org/gnome/desktop/input-sources".xkb-options = [ commonKeymap ];
            "org/gtk/Settings/FileChooser".startup-mode = "cwd";
            "org/gnome/desktop/interface" = {
              gtk-theme = "adw-gtk3";
              color-scheme = "prefer-dark";
            };
          };
        }
      ];
    };
  };
}
