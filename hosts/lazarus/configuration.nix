{ inputs, pkgs, lib, stateVersion, hostname, ... }:

{
  imports = [
    inputs.disko.nixosModules.disko
    ./disko.nix
    ./zram.nix
    ./hardware-configuration.nix
    ./local-packages.nix
    ./nvidia.nix
    ../../nixos/modules
  ];

  environment.systemPackages = [ pkgs.home-manager ];

  networking.hostName = hostname;

  system.stateVersion = stateVersion;

  nix.settings = {
    max-jobs = 2;
    cores = 2;
  };

  boot.kernelPackages = lib.mkForce pkgs.linuxPackages_6_6;
}
