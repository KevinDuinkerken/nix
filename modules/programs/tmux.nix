{
  flake.modules.homeManager.tmux =
    { config, ... }:

    let
      colors = config.theme.colors;
    in

    {
      programs.tmux = {
        enable = true;

        baseIndex = 1;
        escapeTime = 10;
        focusEvents = true;
        historyLimit = 50000;
        keyMode = "vi";
        mouse = false;

        extraConfig = ''
          # General
          setw -g pane-base-index 1
          set -g renumber-windows on
          set -s set-clipboard external

          # Status bar
          set -g status on
          set -g status-position bottom
          set -g status-justify left
          set -g status-style "bg=#${colors.mantle},fg=#${colors.text}"

          # Session
          set -g status-left-length 40
          set -g status-left "#[bg=#${colors.mauve},fg=#${colors.crust},bold] #S #[default] "

          # Windows
          set -g window-status-format " #I:#W "
          set -g window-status-style "bg=#${colors.mantle},fg=#${colors.subtext0}"

          set -g window-status-current-format " #I:#W "
          set -g window-status-current-style "bg=#${colors.blue},fg=#${colors.crust},bold"

          set -g window-status-separator " "

          # Hostname
          set -g status-right-length 40
          set -g status-right "#[fg=#${colors.subtext1}] #H "

          # Pane borders
          set -g pane-border-style "fg=#${colors.surface1}"
          set -g pane-active-border-style "fg=#${colors.mauve}"

          # Copy mode
          set -g mode-style "bg=#${colors.surface1},fg=#${colors.text}"

          # Messages
          set -g message-style "bg=#${colors.surface0},fg=#${colors.text}"
          set -g message-command-style "bg=#${colors.surface0},fg=#${colors.text}"
        '';
      };
    };
}
