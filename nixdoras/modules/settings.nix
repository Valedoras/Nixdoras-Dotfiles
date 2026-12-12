{ ... }:

{
  imports = [
    # normal settings
    ./settings/bootloader.nix
    ./settings/hardware.nix
    ./settings/locales.nix
    ./settings/networking.nix
    # ./settings/sddm.nix
    ./settings/services.nix
    ./settings/user.nix

    # system settings (replaceable when new device or components)
    ./systems/device.nix
    ./systems/drivers.nix
  ];

  # nix settings
  nix = {
    settings.experimental-features = [ "nix-command" "flakes" ];

    gc = {
      automatic = true;
      dates = "daily";
      options = "--max-old-generations 9";
    };
  };
}
