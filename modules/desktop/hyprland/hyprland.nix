{
  flake.modules.nixos.hyprland = {
    programs.hyprland.enable = true;
  };

  flake.modules.homeManager.hyprland =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      home.packages = [
        pkgs.hyprshutdown
      ];

      xdg.configFile."hypr/hyprland.lua".source = ./hyprland.lua;

      xdg.configFile."hypr/theme.lua".text = ''
        return {
          ${lib.concatStringsSep "\n  " (
            lib.mapAttrsToList (name: value: ''${name} = "${value}",'') config.theme.colors
          )}
        }
      '';
    };
}
