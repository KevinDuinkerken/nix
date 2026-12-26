{
  flake.modules.homeManager.mako =
    { config, pkgs, ... }:

    let
      colors = config.theme.colors;
    in

    {
      xdg.configFile."systemd/user/graphical-session.target.wants/mako.service".source =
        "${pkgs.mako}/share/systemd/user/mako.service";

      services.mako = {
        enable = true;

        settings = {
          sort = "-time";
          max-visible = 3;
          default-timeout = 5000;
          ignore-timeout = false;

          anchor = "top-right";
          layer = "top";

          font = "Inter 11";

          width = 360;
          height = 150;

          margin = 10;
          padding = 12;

          border-size = 2;
          border-radius = 12;

          icons = true;
          max-icon-size = 48;

          background-color = "#${colors.base}";
          text-color = "#${colors.text}";
          border-color = "#${colors.mauve}";

          "urgency=low" = {
            border-color = "#${colors.surface1}";
          };

          "urgency=critical" = {
            border-color = "#${colors.red}";
            default-timeout = 0;
            ignore-timeout = true;
          };
        };
      };
    };
}
