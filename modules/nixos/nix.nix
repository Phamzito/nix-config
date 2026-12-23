{ ... }:

{
  # Permitir paquetes con licencias no libres.
  nixpkgs.config.allowUnfree = true;

  # Flakes y caché binario de Sonora.
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    extra-substituters = [ "https://sonora.cachix.org" ];
    extra-trusted-public-keys = [
      "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
    ];
  };
}
