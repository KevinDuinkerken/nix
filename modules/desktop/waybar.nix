{
  flake.modules.homeManager.waybar =
    { config, pkgs, ... }:

    let
      colors = config.theme.colors;

      powerMenu = pkgs.writeShellScript "power-menu" ''
        choice=$(printf '%s\n' Lock Suspend Reboot Shutdown |
          ${pkgs.fuzzel}/bin/fuzzel --dmenu --prompt="Power: ") || exit 0

        case "$choice" in
          Lock)
            loginctl lock-session
            ;;
          Suspend|Reboot|Shutdown)
            confirmation=$(printf '%s\n' No Yes |
              ${pkgs.fuzzel}/bin/fuzzel --dmenu --prompt="$choice? ") || exit 0

            if [ "$confirmation" = "Yes" ]; then
              case "$choice" in
                Suspend)
                  systemctl suspend
                  ;;
                Reboot)
                  ${pkgs.hyprshutdown}/bin/hyprshutdown \
                    --top-label "Restarting..." \
                    --post-cmd "systemctl reboot"
                  ;;
                Shutdown)
                  ${pkgs.hyprshutdown}/bin/hyprshutdown \
                    --top-label "Shutting down..." \
                    --post-cmd "systemctl poweroff"
                  ;;
              esac
            fi
            ;;
        esac
      '';
    in

    {
      programs.waybar = {
        enable = true;

        systemd.enable = true;

        settings.mainBar = {
          layer = "top";
          position = "top";

          height = 36;
          margin-top = 8;
          margin-left = 10;
          margin-right = 10;
          spacing = 4;

          modules-left = [
            "hyprland/workspaces"
          ];

          modules-center = [
            "clock"
          ];

          modules-right = [
            "cpu"
            "memory"
            "network"
            "pulseaudio"
            "power-profiles-daemon"
            "tray"
            "custom/power"
          ];

          "hyprland/workspaces" = {
            format = "{name}";
            sort-by-number = true;
          };

          clock = {
            format = "{:%a %d %b  ·  %H:%M}";
            tooltip-format = "<tt>{calendar}</tt>";
            interval = 1;
          };

          cpu = {
            format = "  {usage}%";
            interval = 5;
          };

          memory = {
            format = "  {percentage}%";
            interval = 5;
          };

          network = {
            format-ethernet = "󰈀  LAN";
            format-wifi = "  {signalStrength}%";
            format-disconnected = "󰖪  Offline";
            interval = 5;
          };

          pulseaudio = {
            format = "{icon}  {volume}%";
            format-muted = "󰝟  Muted";

            format-icons = {
              default = [
                ""
                ""
                ""
              ];
            };

            scroll-step = 5;
            on-click = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          };

          power-profiles-daemon = {
            format = "{icon}";
            tooltip-format = "Power profile: {profile}";

            format-icons = {
              default = "";
              performance = "";
              balanced = "";
              power-saver = "";
            };
          };

          tray = {
            icon-size = 16;
            spacing = 8;
          };

          "custom/power" = {
            format = "";
            tooltip = false;
            on-click = "${powerMenu}";
          };
        };

        style = ''
          * {
            border: none;
            min-height: 0;
            font-family: "Inter", "JetBrainsMono Nerd Font";
            font-size: 13px;
            font-weight: 500;
          }

          window#waybar {
            background-color: #${colors.base};
            color: #${colors.text};
            border: 1px solid #${colors.surface0};
            border-radius: 12px;
          }

          #workspaces {
            background-color: #${colors.mantle};
            border-radius: 8px;
            margin: 4px;
            padding: 2px;
          }

          #workspaces button {
            background: transparent;
            color: #${colors.subtext0};
            border-radius: 6px;
            margin: 0 2px;
            padding: 0 10px;
            box-shadow: none;
            text-shadow: none;
          }

          #workspaces button.active {
            background-color: #${colors.mauve};
            color: #${colors.crust};
            font-weight: 700;
          }

          #workspaces button:hover {
            background-color: #${colors.surface1};
            color: #${colors.text};
          }

          #workspaces button.urgent {
            background-color: #${colors.red};
            color: #${colors.crust};
          }

          #clock {
            color: #${colors.text};
            font-weight: 600;
            padding: 0 12px;
          }

          #cpu,
          #memory,
          #network,
          #pulseaudio,
          #power-profiles-daemon,
          #tray,
          #custom-power {
            background-color: #${colors.mantle};
            border-radius: 8px;
            margin: 4px 0;
            padding: 0 10px;
          }

          #cpu {
            color: #${colors.blue};
          }

          #memory {
            color: #${colors.mauve};
          }

          #network {
            color: #${colors.green};
          }

          #network.disconnected {
            color: #${colors.red};
          }

          #pulseaudio {
            color: #${colors.yellow};
          }

          #pulseaudio.muted {
            color: #${colors.overlay0};
          }

          #power-profiles-daemon.performance {
            color: #${colors.peach};
          }

          #power-profiles-daemon.balanced {
            color: #${colors.blue};
          }

          #power-profiles-daemon.power-saver {
            color: #${colors.green};
          }

          #custom-power {
            color: #${colors.red};
            margin-right: 4px;
          }

          #custom-power:hover {
            background-color: #${colors.red};
            color: #${colors.crust};
          }

          tooltip {
            background-color: #${colors.mantle};
            border: 1px solid #${colors.surface1};
            border-radius: 8px;
          }

          tooltip label {
            color: #${colors.text};
          }
        '';
      };
    };
}
