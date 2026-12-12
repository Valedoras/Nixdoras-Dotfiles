{ ... }:

{
  networking = {
    hostName = "nixdoras";
    useDHCP = false;

    networkmanager = {
      enable = true;
      insertNameservers = [ "1.1.1.1" "1.0.0.1" "9.9.9.9" ];
      dns = "none";

      wifi = {
        powersave = false;
        scanRandMacAddress = false;
      };
    };

    dhcpcd = {
      enable = false;
    };

    nameservers = [
      "1.1.1.1"
      "1.0.0.1"
      "9.9.9.9"
    ];
  };

  boot = {
    extraModprobeConfig = ''
      options iwlwifi power_save=0
    '';
  };
}
