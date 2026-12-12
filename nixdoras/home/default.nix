{ ... }:

{
  imports = [
    ./packages.nix
    ./programs.nix
    ./shells.nix
  ];

  home = {
    username = "valedoras";
    homeDirectory = "/home/valedoras";
    stateVersion = "26.05";
    sessionPath = [
      "$HOME/.cargo/bin"
    ];
  };

  xdg = {
    configFile = {
      # niri
      "niri/config.kdl".source = ./config/niri/config.kdl;
      "niri/configs".source = ./config/niri/configs;

      # alacritty
      "alacritty/alacritty.toml".source = ./config/alacritty/alacritty.toml;
    };
  };
}
