{
  flake.modules.homeManager.fuzzel =
    { config, ... }:

    let
      colors = config.theme.colors;
    in

    {
      programs.fuzzel = {
        enable = true;

        settings = {
          main = {
            terminal = "alacritty -e";
            match-mode = "fzf";
            show-actions = "no";
            exit-on-keyboard-focus-loss = "yes";

            font = "Inter:size=12";
            prompt = "Search: ";

            anchor = "center";
            icons-enabled = "yes";

            width = 42;
            lines = 8;

            horizontal-pad = 16;
            vertical-pad = 12;
            inner-pad = 8;
          };

          colors = {
            background = "${colors.base}ff";
            text = "${colors.text}ff";
            prompt = "${colors.mauve}ff";
            input = "${colors.text}ff";

            match = "${colors.mauve}ff";

            selection = "${colors.surface0}ff";
            selection-text = "${colors.text}ff";
            selection-match = "${colors.mauve}ff";

            border = "${colors.mauve}ff";
          };

          border = {
            width = 2;
            radius = 12;
          };
        };
      };
    };
}
