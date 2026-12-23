{ pkgs, ... }:

{
  programs.gamemode.enable = true;

  services.ananicy = {
    enable = true;
    package = pkgs.ananicy-cpp;
    rulesProvider = pkgs.ananicy-rules-cachyos;
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
  };

  boot.kernel.sysctl = {
    "vm.swappiness" = 100;
  };

  services.scx-loader = {
    enable = true;
    config.default_sched = "scx_lavd";
  };
}
