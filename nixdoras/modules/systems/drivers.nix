{ config, pkgs, ... }:

{
  services.xserver.videoDrivers = [ "modesetting" "nvidia" ];

  hardware = {
    graphics = {
      extraPackages = with pkgs; [
        intel-media-driver
      ];

      enable = true;
      enable32Bit = true;
    };

    cpu = {
      intel = {
        updateMicrocode = config.hardware.enableRedistributableFirmware;
      };
    };

    nvidia = {
      modesetting.enable = true;
      open = true;
      nvidiaSettings = true;
      powerManagement.enable = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;

      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
        sync.enable = false;
        intelBusId  = "PCI:0:2:0";
        nvidiaBusId = "PCI:1:0:0";
      };
    };
  };
}
