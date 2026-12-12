{ inputs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.beta
    inputs.noctalia.homeModules.default
    inputs.areofyl-fetch.homeManagerModules.default
  ];

  programs = {
    home-manager = {
      enable = true;
    };

    zen-browser = {
      enable = true;
    };

    noctalia = {
      enable = true;
    };

    fetch = {
      enable = true;

      info = [
        "os"
        "kernel"
        "disk"
        "memory"
        "battery"
        "uptime"
        "colors"
      ];

      separator = "";
      speed = 2.0;
      spin = "xy";
    };
  };
}
