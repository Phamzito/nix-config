{ pkgs, ... }:

{
  services.udev.packages = [ pkgs.oversteer ];
  environment.systemPackages = [ pkgs.oversteer ];
}
