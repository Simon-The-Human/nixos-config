{
  disko.devices = {
    disk = {
      nvme = {
        type = "div"; # Опечатка в уме, ниже правильно: type = "disk";
        type = "disk";
        device = "/dev/disk/by-id/nvme-ADATA_SX6000LNP_2J0220009729";
        content = {
          type = "gpt";
          partitions = {
            ESP = {
              size = "1G";
              type = "EF00";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = [ "umask=0077" ];
              };
            };
            root = {
              size = "100%";
              content = {
                type = "btrfs";
                extraArgs = [ "-f" ];
                subvolumes = {
                  "/root" = {
                    mountpoint = "/";
                  };
                  "/nix" = {
                    mountpoint = "/nix";
                    mountOptions = [ "compress=zstd" "noatime" ];
                  };
                  "/var" = {
                    mountpoint = "/var";
                  };
                };
              };
            };
          };
        };
        };
      sda = {
        type = "disk";
        device = "/dev/disk/by-id/ata-ADATA_SU650_2N17292NJ6J7";
        content = {
          type = "gpt";
          partitions = {
            pv = {
              size = "100%";
              type = "8E00"; # Linux LVM
              content = {
                type = "lvm_pv";
                vg = "storage_vg";
              };
            };
          };
        };
      };
      sdb = {
        type = "disk";
        device = "/dev/disk/by-id/ata-ADATA_SU650_2K442926NS1A";
        content = {
          type = "gpt";
          partitions = {
            pv = {
              size = "100%";
              type = "8E00";
              content = {
                type = "lvm_pv";
                vg = "storage_vg";
              };
            };
          };
        };
      };
    };
    lvm_vg = {
      storage_vg = {
        type = "lvm_vg";
        lvs = {
          data = {
            size = "100%FREE";
            content = {
              type = "btrfs";
              extraArgs = [ "-f" ];
              subvolumes = {
                "/home" = {
                  mountpoint = "/home";
                  mountOptions = [ "compress=zstd" "noatime" ];
                };
                "/docker" = {
                  mountpoint = "/var/lib/docker";
                  mountOptions = [ "compress=zstd" "noatime" ];
 a               };
                "/libvirt" = {
                  mountpoint = "/var/lib/libvirt";
                  # nodatacow критичен для qemu/libvirt, чтобы не фрагментировать qcow2/raw образы
                  mountOptions = [ "compress=zstd" "noatime" "nodatacow" ];
                };
              };
            };
          };
        };
      };
    };
  };
}
