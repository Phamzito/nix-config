{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/boot.nix
    ../../modules/nixos/desktop.nix
    ../../modules/nixos/audio.nix
    ../../modules/nixos/networking.nix
    ../../modules/nixos/locale.nix
    ../../modules/nixos/nix.nix
    ../../modules/nixos/gaming.nix
    ../../modules/nixos/printing.nix
    ../../modules/nixos/firefox.nix
    ../../modules/nixos/users.nix
  ];

  # Home Manager integrado en NixOS.
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-backup";
    sharedModules = [ inputs.sonora.homeModules.default ];
    users.pham = import ../../home/pham;
  };

  system.stateVersion = "26.11";
}
