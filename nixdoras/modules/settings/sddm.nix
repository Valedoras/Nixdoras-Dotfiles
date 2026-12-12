{ inputs, pkgs, ... }:

{
  imports = [
    inputs.silentSDDM.nixosModules.default
  ];

  programs.silentSDDM = {
    enable = true;
    theme = "default";

    backgrounds = {
      lilith = ../../home/pictures/wallpapers/lilith.png;
    };

    profileIcons = {
      valedoras = ../../home/pictures/profiles/acheron.jpg;
    };

    settings = {
      "General" = {
        background-fill-mode = "fill";
      };
      "LoginScreen" = {
        background = "lilith.png";
        brightness = -0.4;
      };
      "LockScreen" = {
        background = "lilith.png";
        blur = 0;
        brightness = 0.0;
        saturation = 0.0;
      };
      "LockScreen.Clock" = {
        font-family = "GoMono Nerd Font";
        font-size = 190;
        color = "#000000";
      };
      "LockScreen.Date" = {
        font-family = "GoMono Nerd Font";
        color = "#000000";
      };
      "LockScreen.Message" = {
        font-family = "GoMono Nerd Font";
        color = "#000000";
      };
      "LoginScreen.LoginArea.Username" = {
        font-family = "GoMono Nerd Font";
      };
    };
  };

  services = {
    displayManager = {
      sddm = {
        settings.Theme = {
          CursorTheme = "GoogleDot-Black";
          CursorSize = 24;
        };
      };
    };
  };

  fonts.packages = [
    pkgs.nerd-fonts.go-mono
  ];

  environment.systemPackages = [
    pkgs.google-cursor
  ];
}
