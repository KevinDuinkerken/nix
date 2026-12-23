{
  flake.modules.homeManager.starship = { config, lib, ... }: {

    programs.zsh.initContent = lib.mkOrder 2000 ''
      if (( ''${+functions[prompt_starship_precmd]} )); then
        precmd_functions=(prompt_starship_precmd ''${precmd_functions:#prompt_starship_precmd})
      fi
    '';

    programs.starship = {
      enable = true;
      enableBashIntegration = false;
      enableZshIntegration = true;

      configPath =
        "${config.xdg.configHome}/starship/starship.toml";

      settings = {
        add_newline = true;

        palette = "desktop";

        palettes.desktop =
          lib.mapAttrs (_: color: "#${color}") config.theme.colors;

        format = lib.concatStrings [
          "$username"
          "$hostname"
          "$directory"
          "$git_branch"
          "$git_status"
          "$nix_shell"
          "$python"
          "$rust"
          "$nodejs"
          "$cmd_duration"
          "$line_break"
          "$character"
        ];

        username = {
          show_always = false;
          style_user = "bold mauve";
          style_root = "bold red";
          format = "[$user]($style) ";
        };

        hostname = {
          ssh_only = true;
          ssh_symbol = "󰣀 ";
          style = "bold peach";
          format = "[$ssh_symbol$hostname]($style) ";
        };

        directory = {
          style = "bold blue";
          truncation_length = 3;
          truncate_to_repo = false;
          truncation_symbol = "…/";
          read_only_style = "red";
        };

        git_branch = {
          symbol = " ";
          style = "mauve";
          format = "[$symbol$branch]($style) ";
        };

        git_status = {
          style = "yellow";
        };

        nix_shell = {
          symbol = " ";
          style = "sky";
          format = "[$symbol$state]($style) ";
        };

        python = {
          symbol = " ";
          style = "yellow";
        };

        rust = {
          symbol = " ";
          style = "peach";
        };

        nodejs = {
          symbol = " ";
          style = "green";
        };

        cmd_duration = {
          min_time = 2000;
          style = "overlay1";
          format = "took [$duration]($style)";
        };

        character = {
          success_symbol = "[❯](bold green)";
          error_symbol = "[❯](bold red)";
        };
      };
    };
  };
}
