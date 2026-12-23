{
  flake.modules.nixos.regreet = {
    services.displayManager = {
      autoLogin.enable = false;
      regreet.enable = true;
    };

    security.pam.services.greetd.enableGnomeKeyring = true;
  };
}
