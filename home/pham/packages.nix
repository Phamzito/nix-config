{ pkgs, ... }:

{
  home.packages = with pkgs; [
    kdePackages.kate
    opencode
    discord
    keepassxc
    fastfetch
    winetricks
    (epic-games-launcher.override {
      extraPkgs = pkgs: with pkgs; [
        samba4 # ntlm_auth, netapi
        unixODBC
        cabextract
        unzip
        p7zip # winetricks
      ];
    })
  ];
}
