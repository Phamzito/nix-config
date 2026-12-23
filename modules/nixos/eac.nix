{ inputs, pkgs, ... }:

let
  chaotic = inputs.chaotic.legacyPackages.x86_64-linux;
in
{
  nixpkgs.overlays = [
    (final: prev: {
      inherit (chaotic)
        linuxPackages_cachyos-eac-bin
        systemd-boot-cachyos-signed
        systemd_cachyos-eac;
    })
  ];

  chaotic.cachyos-eac.enable = true;

  environment.systemPackages = [ pkgs.sbctl ];

  specialisation.eac.configuration = {
    nixpkgs.config.allowUnfreePackages = [ "epic-games-launcher" ];
    environment.systemPackages = [ pkgs.epic-games-launcher ];
  };
}
