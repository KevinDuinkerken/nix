{
  flake.modules.nixos.zsh = {
    programs.zsh = {
      enable = true;
      enableGlobalCompInit = false;
    };
  };

  flake.modules.homeManager.zsh = { config, ... }: {
    programs.zsh = {
      enable = true;
      package = null;

      dotDir = config.home.homeDirectory;

      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      setOptions = [
        "INTERACTIVE_COMMENTS"
      ];

      history.path =
        "${config.home.homeDirectory}/.zsh_history";
    };
  };
}
