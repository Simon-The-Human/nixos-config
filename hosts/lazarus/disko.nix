{
  disko.devices = {
    disk = {
      sda = {
        type = "disk";
        device = "/dev/disk/by-id/ata-ADATA_SU650_2N17292NJ6J7";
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
          root = {
            size = "100%FREE";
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
                "/home" = {
                  mountpoint = "/home";
                  mountOptions = [ "compress=zstd" "noatime" ];
                };
                "/docker" = {
                  mountpoint = "/var/lib/docker";
                  mountOptions = [ "compress=zstd" "noatime" ];
                };
                "/libvirt" = {
                  mountpoint = "/var/lib/libvirt";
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
