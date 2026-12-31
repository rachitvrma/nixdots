{
  flake.nixosModules.theme_n_fonts =
    { pkgs, ... }:
    {
      gtk.iconCache.enable = true;
      qt.enable = true;

      fonts = {
        # Needed so symbols-only Nerd Font etc. are picked up as fallbacks.
        packages = with pkgs; [
          nerd-fonts.symbols-only
          nerd-fonts.iosevka
          noto-fonts
          noto-fonts-cjk-sans
          noto-fonts-cjk-serif
          noto-fonts-color-emoji
          cantarell-fonts
          symbola # Fallback fonts for Emacs
        ];

        fontDir.enable = true;

        # Same family names as stow/fontconfig/.../52-default-fonts.conf, so
        # the system and the user config no longer disagree.
        fontconfig = {
          enable = true;
          defaultFonts = {
            monospace = [ "Iosevka Nerd Font" ];
            serif = [ "Iosevka Nerd Font" ];
            sansSerif = [ "Iosevka Nerd Font" ];
            emoji = [ "Noto Color Emoji" ];
          };
        };
      };
    };
}
