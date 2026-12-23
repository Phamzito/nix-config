{ pkgs, ... }:

{
  programs.steam = {
    enable = true;

    # Herramientas de compatibilidad extra: GE-Proton.
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];

    # Protontricks para usar winetricks con juegos de Steam.
    protontricks.enable = true;
  };
}
