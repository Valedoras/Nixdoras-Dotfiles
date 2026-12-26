{ pkgs, ... }:

{
  nixpkgs = {
    config = {
      allowUnfree = true;

      permittedInsecurePackages = [
        # add
      ];
    };
  };

  environment.systemPackages = with pkgs; [
    # max 10 lines per each

    # apps
    nautilus
    librewolf
    steam
    localsend

    # code editors
    vim
    neovim
    zed-editor

    # terminals
    alacritty
    kitty
    foot

    # essentials
    wl-clipboard
    xwayland-satellite
    playerctl
    ffmpeg
    brightnessctl
    imagemagick
    unzip
    wget
    xz
    vlc

    # essentials 1
    gnutar
    pavucontrol
    mpv
    nil
    chafa
    nixd
    qview
    pciutils
    iw
    lm_sensors

    # essentials 2
    protonplus
    slurp
    mako
    git
    wlr-randr
    gcc
    p7zip

    # environments
    mpvpaper
    quickshell

    # programming languages
    rustc

    # package managers
    cargo
  ];

  fonts = {
    fontconfig = {
      enable = true;
    };

    packages = with pkgs; [
      nerd-fonts.go-mono
      nerd-fonts.jetbrains-mono
    ];
  };
}
