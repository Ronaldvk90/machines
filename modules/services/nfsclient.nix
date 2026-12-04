{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [
    nfs-utils
  ];

  fileSystems."/mnt/ronald" = {
    device = "10.10.10.3:/mnt/storage/home/ronald";
    fsType = "nfs4";
    options = [ "x-systemd.automount" ];
  };

  fileSystems."/mnt/debbie" = {
    device = "10.10.10.3:/mnt/storage/home/debbie";
    fsType = "nfs4";
    options = [ "x-systemd.automount" ];
  };
}