{ config, ... }:

{
  flake.modules.nixos.common = {
    imports = with config.flake.modules.nixos; [
      locale
      nix
    ];
  };
}
