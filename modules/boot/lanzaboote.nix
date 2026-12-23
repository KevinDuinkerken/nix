{ inputs, ... }:

{
  flake.modules.nixos.lanzaboote = { pkgs, ... }: {
    imports = [
      inputs.lanzaboote.nixosModules.lanzaboote
    ];

    boot = {
      lanzaboote = {
        enable = true;
        configurationLimit = 3;
        pkiBundle = "/var/lib/sbctl";
      };

      loader = {
        efi.canTouchEfiVariables = true;
        systemd-boot.enable = false;
      };
    };

    environment.systemPackages = [
      pkgs.sbctl
    ];
  };
}
