{ pkgs, ... }:

{
  # systemd-boot EFI.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Último kernel disponible.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Gráficos (necesario para Steam y escritorios Wayland/X11).
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
}
