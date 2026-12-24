{ pkgs, ... }:

{
  home.packages = with pkgs; [
    kdePackages.kate
    opencode
    discord
    keepassxc
    fastfetch
    btop
    snapshot
  ];
}
