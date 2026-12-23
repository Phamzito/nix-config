{ config, pkgs, ... }:
{
  home.username = "pham";
  home.homeDirectory = "/home/pham";
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    kdePackages.kate
    opencode
    discord
    keepassxc
  ];

  programs.git.enable = true;
  programs.sonora.enable = true;
}
