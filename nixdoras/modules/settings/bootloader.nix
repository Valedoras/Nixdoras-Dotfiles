{ pkgs, ... }:

{
  boot = {
    loader = {
      efi = {
        canTouchEfiVariables = true;
      };

      limine = {
        enable = true;
        maxGenerations = 9;
        style = {
          interface.resolution = "1920x1080@60";
          wallpapers = [ ../../home/pictures/wallpapers/lilith2.png ];
          wallpaperStyle = "centered";
        };
      };
    };

    plymouth = {
      enable = true;
      theme = "spinner";
    };

    consoleLogLevel = 3;

    kernelParams = [
      "video=1920x1080"
      "quiet"
      "splash"
      "loglevel=3"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];

    kernelPackages = pkgs.linuxPackages_latest;
  };
}
