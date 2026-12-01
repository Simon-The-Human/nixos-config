{ config, lib, pkgs, ... }:

{
  hardware.enableRedistributableFirmware = true;

  # GTX 1050 Ti = Pascal. Открытые модули NVIDIA — только Turing+, поэтому open = false.
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.graphics = {
    enable = true;
    enable32Bit = true;          # Steam
  };
  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    nvidiaSettings = true;
    # 580 — последняя ветка NVIDIA с поддержкой Pascal.
    # Если stable в 26.05 уже новее, раскомментируй:
    # package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
  };

  programs.niri.enable = true;   # ПРОВЕРИТЬ: есть ли модуль в nixpkgs 26.05

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gnome pkgs.xdg-desktop-portal-gtk ];
    config.common.default = [ "gnome" "gtk" ];
  };

  services.gvfs.enable = true;       # nautilus: корзина и монтирование
  services.udisks2.enable = true;
  security.polkit.enable = true;

  # 16 ГБ: переопределяем общий zram.nix, иначе конфликт определений
  zramSwap.memoryPercent = lib.mkForce 50;
  zramSwap.algorithm = lib.mkForce "zstd";
  boot.kernel.sysctl."vm.swappiness" = 180;

  boot.loader.systemd-boot.configurationLimit = 15;   # ESP на 1 ГБ
  boot.initrd.services.lvm.enable = true;             # VG пула активен до монтирования

  nix.settings = {
    auto-optimise-store = true;
    max-jobs = 4;
    cores = 2;
  };
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  environment.sessionVariables.NIXOS_OZONE_WL = "1";  # Electron-приложения в Wayland
}
