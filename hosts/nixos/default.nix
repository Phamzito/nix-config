{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    inputs.nixos-hardware.nixosModules.common-cpu-amd
    inputs.nixos-hardware.nixosModules.common-cpu-amd-pstate
    inputs.nixos-hardware.nixosModules.common-gpu-amd
    inputs.nixos-hardware.nixosModules.common-pc
    inputs.nixos-hardware.nixosModules.common-pc-ssd
    inputs.chaotic.nixosModules.cachyos-eac
    inputs.chaotic.nixosModules.nyx-cache
    ../../modules/nixos/boot.nix
    ../../modules/nixos/desktop.nix
    ../../modules/nixos/audio.nix
    ../../modules/nixos/networking.nix
    ../../modules/nixos/locale.nix
    ../../modules/nixos/nix.nix
    ../../modules/nixos/gaming.nix
    ../../modules/nixos/performance.nix
    ../../modules/nixos/eac.nix
    ../../modules/nixos/printing.nix
    ../../modules/nixos/flatpak.nix
    ../../modules/nixos/appimage.nix
    ../../modules/nixos/firefox.nix
    ../../modules/nixos/wheel.nix
    ../../modules/nixos/users.nix
  ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-backup";
    sharedModules = [ inputs.sonora.homeModules.default ];
    users.pham = import ../../home/pham;
  };

  system.stateVersion = "26.11";
}
