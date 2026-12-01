{ pkgs, ... }:

{
  # Системный уровень: udev-правила, обёрки, системные юниты/D-Bus,
  # сессионные файлы, либо нужно root до логина (путь починки по SSH).

  environment.systemPackages = with pkgs; [
    # Диски и железо
    gparted
    parted
    btrfs-progs      # пул: usage / balance / scrub / replace
    lvm2             # VG и LV пула
    dosfstools       # ESP
    nvme-cli
    smartmontools    # износ SATA SSD в пуле
    usbutils
    pciutils

    # Сеть и диагностика — не должны зависеть от пула
    dig
    tcpdump
    ethtool
    iperf3
    openvpn
    openconnect
    networkmanager-openvpn
    networkmanager-openconnect
    openldap
    cyrus_sasl

    # Виртуализация: хостовая сторона
    qemu_kvm         # один QEMU вместо qemu_full + qemu_kvm
    guestfs-tools
    virt-viewer      # вместо spice-vdagent (он для гостя)

    # Съёмные носители
    ntfs3g           # mount-хелпер ищется в системном профиле

    # Минимум для root и tty
    vim
    git
    curl
    wget
    htop
    file
    unzip
    zip
    lsof
    psmisc
    rsync

    xwayland         # для xwayland-satellite из home
  ];

  fonts = {
    packages = with pkgs; [
      jetbrains-mono
      noto-fonts
      noto-fonts-color-emoji
      twemoji-color-font
      font-awesome
      powerline-fonts
      powerline-symbols
      nerd-fonts.symbols-only
      fira-code
      fira-code-symbols
    ];
    fontconfig.defaultFonts.monospace = [ "Fira Code" ];
  };
}
