{ config, ... }:

let
  colors = {
    base = "1e1e2e";
    blue = "89b4fa";
    crust = "11111b";
    flamingo = "f2cdcd";
    green = "a6e3a1";
    lavender = "b4befe";
    mantle = "181825";
    maroon = "eba0ac";
    mauve = "cba6f7";
    overlay0 = "6c7086";
    overlay1 = "7f849c";
    overlay2 = "9399b2";
    peach = "fab387";
    pink = "f5c2e7";
    red = "f38ba8";
    rosewater = "f5e0dc";
    sapphire = "74c7ec";
    sky = "89dceb";
    subtext0 = "a6adc8";
    subtext1 = "bac2de";
    surface0 = "313244";
    surface1 = "45475a";
    surface2 = "585b70";
    teal = "94e2d5";
    text = "cdd6f4";
    yellow = "f9e2af";
  };
in

{
  flake.modules.nixos.catppuccin-mocha =
    { config, lib, pkgs, ... }: {

      services.displayManager.regreet =
        lib.mkIf config.services.displayManager.regreet.enable {
          cursorTheme = {
            name = "catppuccin-mocha-mauve-cursors";
            package = pkgs.catppuccin-cursors.mochaMauve;
          };

          font = {
            name = "Inter";
            package = pkgs.inter;
            size = 14;
          };

          iconTheme = {
            name = "Papirus-Dark";
            package = pkgs.papirus-icon-theme;
          };

          theme = {
            name = "adw-gtk3-dark";
            package = pkgs.adw-gtk3;
          };

          settings = {
            background = {
              path = toString
                pkgs.nixos-artwork.wallpapers.catppuccin-mocha.gnomeFilePath;

              fit = "Cover";
            };

            GTK.application_prefer_dark_theme = true;
          };

          extraCss = ''
            @define-color accent_color #${colors.mauve};
            @define-color accent_bg_color #${colors.mauve};
            @define-color accent_fg_color #${colors.base};

            frame.background {
              background-color: #${colors.base};
              color: #${colors.text};
              border-radius: 12px;
              box-shadow: 0 4px 24px rgba(0, 0, 0, 0.35);
            }

            entry {
              background-color: #${colors.surface0};
              color: #${colors.text};
              border: 1px solid #${colors.surface1};
              border-radius: 8px;
            }

            entry:focus {
              border-color: #${colors.mauve};
            }

            button {
              background-color: #${colors.surface0};
              color: #${colors.text};
              border-radius: 8px;
            }

            button:hover {
              background-color: #${colors.surface1};
            }

            button.suggested-action {
              background-color: #${colors.mauve};
              color: #${colors.base};
            }

            button.suggested-action:hover {
              background-color: #${colors.lavender};
            }
          '';
        };
    };

  flake.modules.homeManager.catppuccin-mocha = { pkgs, ... }: {
    imports = [
      config.flake.modules.homeManager.theme
    ];

    theme.colors = colors;

    theme.wallpaper =
      pkgs.nixos-artwork.wallpapers.catppuccin-mocha.gnomeFilePath;
  };
}
