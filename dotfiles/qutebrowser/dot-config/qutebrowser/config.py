# qutebrowser config.py
# pylint: disable=C0111
# c = c  # noqa: F821
# config = config  # noqa: F821

config.load_autoconfig(False)

# --- Appearance & Colors ---
c.colors.webpage.darkmode.enabled = True
c.colors.webpage.preferred_color_scheme = "dark"
c.completion.height = "30%"

# --- Fonts ---
FONT = "Iosevka Nerd Font"
c.fonts.default_family = FONT
c.fonts.default_size = "12pt"
c.fonts.web.size.default = 16

for family in ("cursive", "fantasy", "fixed", "sans_serif", "serif", "standard"):
    setattr(c.fonts.web.family, family, FONT)

# --- Content & Privacy ---
c.content.blocking.method = "both"
c.content.blocking.whitelist = []
c.content.javascript.clipboard = "access"
c.content.javascript.modal_dialog = True
c.content.webgl = False

# --- External Editor (Neovim in Kitty) ---
c.editor.command = [
    "kitty",
    "--class",
    "floating",
    "-e",
    "nvim",
    "-f",
    "{file}",
    "-c",
    "normal {line}G{column0}l",
]

# --- Aliases ---
c.aliases["mpv"] = "spawn -u view_in_mpv"

# --- Search Engines ---
c.url.searchengines.update(
    {
        # General & Reference
        "g": "https://www.google.com/search?hl=en&q={}",
        "ddg": "https://duckduckgo.com/?q={}",
        "w": "https://en.wikipedia.org/wiki/Special:Search?search={}&go=Go&ns0=1",
        "aw": "https://wiki.archlinux.org/?search={}",
        # Nix / NixOS
        "np": "https://search.nixos.org/packages?channel=unstable&query={}",
        "no": "https://search.nixos.org/options?channel=unstable&query={}",
        "nw": "https://wiki.nixos.org/index.php?search={}",
        "hm": "https://home-manager-options.extranix.com/?query={}&release=master",
        # Code & Dev
        "gh": "https://github.com/search?q={}&type=repositories",
        "go": "https://pkg.go.dev/search?q={}",
        "mdn": "https://developer.mozilla.org/en-US/search?q={}",
        "so": "https://stackoverflow.com/search?q={}",
        "crate": "https://crates.io/search?q={}",
        # Media & Music
        "mb": "https://musicbrainz.org/search?query={}&type=release&method=indexed",
        "mba": "https://musicbrainz.org/search?query={}&type=artist&method=indexed",
        "yt": "https://www.youtube.com/results?search_query={}",
        "ytm": "https://music.youtube.com/search?q={}",
    }
)

# --- Theme ---
config.source("noctalia/colors.py")
