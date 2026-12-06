{ config, pkgs, lib, ... }:

{
  #boot.zfs.devNodes = "/dev/disk/by-path";
  #boot.zfs.forceImportRoot = false;
  boot.zfs.forceImportRoot = true;
  boot.supportedFilesystems = [ "zfs" ];
  #boot.zfs.extraPools = [ "storage" ];

  environment.systemPackages = with pkgs; [
    zfs
  ];

  services.zfs.trim.enable = true;
}