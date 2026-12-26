{ config, pkgs, ... }:

{
  boot = {
    extraModulePackages = [
      config.boot.kernelPackages.msi-ec
    ];

    kernelModules = [
      "msi-ec"
    ];
  };

  systemd = {
    tmpfiles.rules = [
      "w /sys/devices/platform/msi-ec/fan_mode - - - - auto"
      "w /sys/devices/platform/msi-ec/shift_mode - - - - sport"
      "w /sys/class/power_supply/BAT1/charge_control_end_threshold - - - - 80"
    ];

    services.cooler-boost = {
      wantedBy = [ "multi-user.target" ];
      after = [ "systemd-modules-load.service" ];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        ExecStart = "${pkgs.runtimeShell} -c 'echo on > /sys/devices/platform/msi-ec/cooler_boost'";
        ExecStop = "${pkgs.runtimeShell} -c 'echo off > /sys/devices/platform/msi-ec/cooler_boost'";
      };
    };
  };
}
