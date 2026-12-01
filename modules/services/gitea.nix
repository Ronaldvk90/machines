{ config, pkgs, lib, ... }:

{
  services.gitea = {
    enable = true;
    stateDir = "/storage/gitea";
  };
}