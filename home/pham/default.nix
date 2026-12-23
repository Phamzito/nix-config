{ ... }:

{
  imports = [
    ./packages.nix
    ./programs
    ./gaming
  ];

  home.username = "pham";
  home.homeDirectory = "/home/pham";
  home.stateVersion = "26.11";
}
