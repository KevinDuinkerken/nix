{
  flake.modules.nixos.power-management = {
    services.power-profiles-daemon.enable = true;
  };
}
