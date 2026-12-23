{ pkgs, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_cachyos-eac-bin;

  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
}
