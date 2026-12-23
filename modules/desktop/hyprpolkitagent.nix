{
  flake.modules.nixos.hyprpolkitagent = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.hyprpolkitagent
    ];

    systemd.packages = [
      pkgs.hyprpolkitagent
    ];
  };
}
