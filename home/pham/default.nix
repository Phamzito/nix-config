{ ... }:

{
  imports = [
    ./packages.nix
    ./programs
  ];

  home.username = "pham";
  home.homeDirectory = "/home/pham";
  home.stateVersion = "26.11";
}
