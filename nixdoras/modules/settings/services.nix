{ ... }:

{
  services = {
    displayManager = {
      ly.enable = true;
    };

    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;
    };

    gnome = {
       gnome-keyring.enable = true;
     };

    pulseaudio.enable = false;

    power-profiles-daemon.enable = true;

    upower.enable = true;

    thermald.enable = true;
  };
}
