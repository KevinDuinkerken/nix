{
  flake.modules.nixos.hyprlock = {
    programs.hyprlock.enable = true;
  };

  flake.modules.homeManager.hyprlock =
    { config, pkgs, ... }:

    let
      colors = config.theme.colors;
    in

    {
      programs.hyprlock = {
        enable = true;
        package = null;

        settings = {
          background = {
            monitor = "";
            path = config.theme.wallpaper;
            color = "rgba(${colors.base}ff)";

            blur_passes = 3;
            blur_size = 8;
            brightness = 0.65;
          };

          label = [
            {
              monitor = "";
              text = "$TIME";

              color = "rgba(${colors.text}ff)";
              font_size = 80;
              font_family = "Inter";

              position = "0, 260";
              halign = "center";
              valign = "center";
            }

            {
              monitor = "";
              text = "cmd[update:60000] ${pkgs.coreutils}/bin/date '+%A, %d %B'";

              color = "rgba(${colors.subtext0}ff)";
              font_size = 20;
              font_family = "Inter";

              position = "0, 180";
              halign = "center";
              valign = "center";
            }

            {
              monitor = "";
              text = "$USER";

              color = "rgba(${colors.text}ff)";
              font_size = 20;
              font_family = "Inter";

              position = "0, 65";
              halign = "center";
              valign = "center";
            }
          ];

          input-field = {
            monitor = "";

            size = "320, 55";
            rounding = 16;
            outline_thickness = 2;

            inner_color = "rgba(${colors.mantle}ff)";
            outer_color = "rgba(${colors.mauve}ff)";
            font_color = "rgba(${colors.text}ff)";

            check_color = "rgba(${colors.green}ff)";
            fail_color = "rgba(${colors.red}ff)";

            dots_size = 0.25;
            dots_spacing = 0.25;
            dots_center = true;

            fade_on_empty = false;

            placeholder_text = "Enter password";
            fail_text = "Incorrect password";

            position = "0, 0";
            halign = "center";
            valign = "center";
          };
        };
      };
    };
}
