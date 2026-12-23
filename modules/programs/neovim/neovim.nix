{
  flake.modules.homeManager.neovim = { pkgs, ... }: {
    programs.neovim = {
      enable = true;

      plugins = with pkgs.vimPlugins; [
        catppuccin-nvim
      ];

      initLua = builtins.readFile ./init.lua;
    };
  };
}
