{
  flake.modules.nixos."1password" = { lib, ... }: {
    nixpkgs.config.allowUnfreePredicate =
      pkg:
      builtins.elem (lib.getName pkg) [
        "1password"
        "1password-cli"
      ];

    programs._1password.enable = true;

    programs._1password-gui = {
      enable = true;
      polkitPolicyOwners = [ "kevin" ];
    };
  };

  flake.modules.homeManager."1password" = {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;

      settings."*" = {
        ForwardAgent = false;
        IdentityAgent = "~/.1password/agent.sock";
      };
    };
  };
}
