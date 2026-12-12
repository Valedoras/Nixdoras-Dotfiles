{ inputs, pkgs, ... }:

{
  imports = [
    inputs.mangowm.nixosModules.mango
    "${inputs.ski}/nix/module.nix"
  ];

  programs = {
    # wm/wc
    niri = {
      enable = true;
    };

    mango = {
      enable = true;
    };

    # apps
    ski = {
      enable = true;
    };

    nix-ld = {
      enable = true;
    };

    gamemode = {
      enable = true;
    };

    obs-studio = {
      enable = true;
      package = pkgs.obs-studio.override { cudaSupport = true; };
      plugins = with pkgs.obs-studio-plugins; [
        wlrobs
        obs-vkcapture
      ];
    };

    gpu-screen-recorder = {
      enable = true;
      ui.enable = true;
    };

    appimage = {
      enable = true;
      binfmt = true;
    };
  };
}
