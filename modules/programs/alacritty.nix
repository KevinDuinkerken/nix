{
  flake.modules.homeManager.alacritty =
    { config, ... }:

    let
      colors = config.theme.colors;
    in

    {
      programs.alacritty = {
        enable = true;

        settings = {
          window = {
            decorations = "None";
            opacity = 0.95;

            padding = {
              x = 12;
              y = 12;
            };

            dynamic_padding = true;
          };

          font = {
            normal = {
              family = "JetBrainsMono Nerd Font Mono";
              style = "Regular";
            };

            size = 12.0;
          };

          cursor.style = {
            blinking = "Off";
            shape = "Block";
          };

          scrolling.history = 50000;

          colors = {
            primary = {
              background = "#${colors.base}";
              foreground = "#${colors.text}";
            };

            cursor = {
              text = "#${colors.base}";
              cursor = "#${colors.rosewater}";
            };

            selection = {
              text = "#${colors.base}";
              background = "#${colors.rosewater}";
            };

            normal = {
              black = "#${colors.surface1}";
              red = "#${colors.red}";
              green = "#${colors.green}";
              yellow = "#${colors.yellow}";
              blue = "#${colors.blue}";
              magenta = "#${colors.pink}";
              cyan = "#${colors.teal}";
              white = "#${colors.subtext1}";
            };

            bright = {
              black = "#${colors.surface2}";
              red = "#${colors.red}";
              green = "#${colors.green}";
              yellow = "#${colors.yellow}";
              blue = "#${colors.blue}";
              magenta = "#${colors.pink}";
              cyan = "#${colors.teal}";
              white = "#${colors.subtext0}";
            };

            indexed_colors = [
              {
                index = 16;
                color = "#${colors.peach}";
              }
              {
                index = 17;
                color = "#${colors.rosewater}";
              }
            ];
          };
        };
      };
    };
}
