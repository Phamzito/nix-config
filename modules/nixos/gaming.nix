{ pkgs, ... }:

{
  programs.steam = {
    enable = true;

    extraPackages = with pkgs; [
      mangohud
    ];

    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];

    protontricks.enable = true;
  };
}
