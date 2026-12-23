{ pkgs, ... }:

{
  home.packages = [
    (pkgs.epic-games-launcher.override {
      extraPkgs = pkgs: with pkgs; [
        samba4
        unixodbc
        cabextract
        unzip
        p7zip
      ];
    })
  ];
}
