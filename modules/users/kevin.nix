{
  flake.modules.nixos.kevin = { pkgs, ... }: {
    users.users.kevin = {
      isNormalUser = true;
      extraGroups = [ "wheel" ];
      shell = pkgs.zsh;
    };
  };

  flake.modules.homeManager.kevin = {
    home.stateVersion = "26.11";
  };
}
