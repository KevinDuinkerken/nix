{
  flake.modules.nixos.nix = {
    nix.settings = {
      accept-flake-config = false;

      experimental-features = [
        "nix-command"
        "flakes"
      ];

      require-sigs = true;
      sandbox = true;
      trusted-users = [ "root" ];
    };
  };
}
