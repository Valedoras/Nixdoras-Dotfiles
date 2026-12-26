{ ... }:

{
  programs = {
    bash = {
      enable = true;

      initExtra = ''
        fastfetch
      '';

      shellAliases = {
        snrs = "sudo nixos-rebuild switch --flake /home/nixdoras#nixdoras; mommy";
        snrs-st = "sudo nixos-rebuild switch --flake /home/nixdoras#nixdoras --show-trace; mommy";
        sncgd = "sudo nix-collect-garbage -d; mommy";
        nfu = "cd /home/nixdoras; nix flake update";
        vimnixdoras = "vim /home/nixdoras";
        zednixdoras = "zeditor /home/nixdoras";
        zedconfig = "zeditor /home/valedoras/.config";

        # msi special aliases
        msboff = "echo off | sudo tee /sys/devices/platform/msi-ec/cooler_boost";
        msbon = "echo on  | sudo tee /sys/devices/platform/msi-ec/cooler_boost";
      };
    };

    fish = {
      enable = true;

      interactiveShellInit = ''
        fastfetch
      '';

      shellAliases = {
        snrs = "sudo nixos-rebuild switch --flake /home/nixdoras#nixdoras; mommy";
        snrs-st = "sudo nixos-rebuild switch --flake /home/nixdoras#nixdoras --show-trace; mommy";
        sncgd = "sudo nix-collect-garbage -d; mommy";
        nfu = "cd /home/nixdoras; nix flake update";
        vimnixdoras = "vim /home/nixdoras";
        zednixdoras = "zeditor /home/nixdoras";
        zedconfig = "zeditor /home/valedoras/.config";
        ckft = "fc-list : family | sort | uniq";

        # msi special aliases
        msboff = "echo off | sudo tee /sys/devices/platform/msi-ec/cooler_boost";
        msbon = "echo on  | sudo tee /sys/devices/platform/msi-ec/cooler_boost";
      };
    };
  };
}
