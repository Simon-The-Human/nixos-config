{ ... }:

{
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
    priority = 999;
  };
  boot.kernel.sysctl."vm.swappiness" = 180;
}
