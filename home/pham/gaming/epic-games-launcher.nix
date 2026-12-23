{ pkgs, ... }:

{
  home.packages = [
    (pkgs.epic-games-launcher.override {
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
