{ config, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;
  # TODO: выяснить, кто тянет EOL python2; точные версии ломаются при каждом апдейте
  nixpkgs.config.permittedInsecurePackages = [
    "python-2.7.18.8"
    "pnpm-10.29.2"
  ];

  home.packages = with pkgs; [
    # Обёртка над СИСТЕМНЫМ steam: из home-профиля нет 32-битных драйверов и udev-правил
    (writeShellScriptBin "steam" ''
      exec /run/current-system/sw/bin/steam -cef-disable-gpu "$@"
    '')

    # Desktop apps
    anki
    alacritty
    audacity
    imv
    mpv
    obs-studio
    pavucontrol
    pamixer
    nautilus
    qbittorrent
    libreoffice
    zoom-us
    vesktop
    experimental.telegram-desktop
    experimental.yandex-disk
    experimental.yandex-music
    experimental.brave
    (vivaldi.override {
      proprietaryCodecs = true;
      enableWidevine = false;
    })
    mattermost-desktop
    mmctl
    mongodb-compass
    unstable.freecad-wayland
    mindustry-wayland
    unstable.luanti
    glaxnimate

    # Wayland / niri
    xwayland-satellite
    fuzzel
    waybar
    mako
    libnotify
    wl-clipboard
    cliphist
    wtype
    playerctl
    unstable.nwg-look
    polkit_gnome     # агент polkit: без него gparted/virt-manager не смогут авторизоваться
    xdg-utils
    grim
    slurp
    swappy
    showmethekey
    awww

    # CLI utils
    bc
    bottom
    htop
    fastfetch
    microfetch
    cava
    fzf
    fd
    ripgrep
    tree
    wget
    yt-dlp
    lux
    ffmpeg
    ffmpegthumbnailer
    mediainfo
    unrar
    unzip
    zip
    f3
    pwgen
    openssl
    pandoc
    ranger
    ueberzugpp
    w3m
    silicon
    bemoji
    git-graph
    lazygit
    docker-compose
    nix-index
    nix-prefetch-scripts
    cachix
    direnv
    nixfmt
    minikube
    # unstable.awscli
    experimental.yandex-cloud
    unstable.openfortivpn-webview
    kafkactl
    ansible
    packer
    allure

    # Coding — временно глобально, потом в devShell проектов
    gcc
    gnumake
    cmake
    libtool
    # python313
    uv
    unstable.poetry
    pyenv
    jupyter
    sqlite
    graphviz
    mermaid-cli
    racket
    experimental.emacs
    experimental.emacsPackages.vterm
  ];
}
