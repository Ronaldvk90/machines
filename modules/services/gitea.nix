{ config, pkgs, lib, ... }:

{
  services.gitea = {
    enable = true;
    settings.server.ROOT_URL = "https://gitea.bttf.lan/";
    stateDir = "/storage/gitea";
  };
}