{ config, pkgs, lib, ... }:

{
 home-manager.users.ronald = {
  imports = [
    ../../home/ronald/server.nix
    ./flserver.nix
  ];
};
}