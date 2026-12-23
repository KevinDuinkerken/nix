{
  flake.modules.homeManager.theme = { lib, ... }: {
    options.theme = {
      colors = lib.mkOption {
        type = lib.types.attrsOf lib.types.str;
        description = "Central desktop color palette.";
      };

      wallpaper = lib.mkOption {
        type = lib.types.str;
        description = "Desktop wallpaper path.";
      };
    };
  };
}
