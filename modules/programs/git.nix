{
  flake.modules.homeManager.git = {
    programs.git = {
      enable = true;

      settings = {
        core.editor = "nvim";
        fetch.prune = true;
        init.defaultBranch = "main";
        pull.ff = "only";

        push = {
          autoSetupRemote = true;
          default = "simple";
        };

        user = {
          name = "Kevin Duinkerken";
          email = "344695401+KevinDuinkerken@users.noreply.github.com";
          useConfigOnly = true;
        };
      };
    };
  };
}
