{ inputs, config, ... }:

{
  flake.modules.nixos.workstation = {
    imports = with config.flake.modules.nixos; [
      config.flake.modules.nixos."1password"
      apparmor
      audit
      catppuccin-mocha
      common
      firewall
      firefox
      gnome-keyring
      graphics
      hardening
      home-manager
      hypridle
      hyprland
      hyprlock
      hyprpolkitagent
      kevin
      lanzaboote
      pipewire
      power-management
      regreet
      sudo
      systemd-networkd
      workstation-hardware
      zsh
    ];

    networking.hostName = "workstation-test";
    system.stateVersion = "26.11";

    home-manager.users.kevin = { lib, pkgs, ... }:

      let
        signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBPrCajHo4ZZ5QsQOQF2cCfslTa9avYDIJtQd3OJs6oV";
      in

      {
        imports = with config.flake.modules.homeManager; [
          config.flake.modules.homeManager."1password"
          alacritty
          catppuccin-mocha
          cursor
          fonts
          fuzzel
          git
          gnome-keyring
          gtk
          hypridle
          hyprland
          hyprlock
          hyprpaper
          kevin
          mako
          neovim
          screenshots
          starship
          tmux
          waybar
          zsh
        ];

        programs.git.signing = {
          allowedSigners = ''
            344695401+KevinDuinkerken@users.noreply.github.com namespaces="git" ${signingKey}
          '';

          format = "ssh";
          key = signingKey;
          signByDefault = true;
          signer = lib.getExe' pkgs._1password-gui "op-ssh-sign";
        };

        xdg.configFile."1Password/ssh/agent.toml".text = ''
          [[ssh-keys]]
          item = "GitHub - NUC - NixOS - Authentication"

          [[ssh-keys]]
          item = "GitHub - NUC - NixOS - Signing"
        '';
      };
  };

  flake.nixosConfigurations.workstation-test =
    inputs.nixpkgs.lib.nixosSystem {
      modules = [
        config.flake.modules.nixos.workstation
      ];
    };
}
