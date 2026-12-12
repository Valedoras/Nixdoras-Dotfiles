{ ... }:

{
  services = {
    flatpak = {
      enable = true;
      packages = [
        # { appId = "moe.launcher.an-anime-game-launcher"; origin = "flathub"; }
      ];
    };
  };
}
