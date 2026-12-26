{ pkgs, config, ... }:

{
  system.fsPackages = [ pkgs.bindfs ];

  fileSystems = let
    mkRoSymBind = path: {
      device = path;
      fsType = "fuse.bindfs";
      options = [ "ro" "resolve-symlinks" "x-gvfs-hide" ];
    };
    aggregatedFonts = pkgs.buildEnv {
      name = "system-fonts";
      paths = config.fonts.packages;
      pathsToLink = [ "/share/fonts" ];
    };
  in {
    "/usr/share/fonts" = mkRoSymBind "${aggregatedFonts}/share/fonts";
  };

  # Do "rm -rf ~/.var/app/*/cache/fontconfig" when new fonts is installed

  services = {
    flatpak = {
      enable = true;
      packages = [
        # { appId = "moe.launcher.an-anime-game-launcher"; origin = "flathub"; }
        { appId = "md.obsidian.Obsidian"; origin = "flathub"; }
        { appId = "one.ablaze.floorp"; origin = "flathub"; }
      ];
    };
  };
}
