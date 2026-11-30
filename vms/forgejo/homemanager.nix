{ config, pkgs, lib, ... }:

{
  home-manager.users.ronald = import ../../home/ronald/server.nix;
}