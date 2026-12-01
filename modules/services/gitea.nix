{ config, pkgs, lib, ... }:

{
  services.gitea = {
    enable = true;
    settings.server.ROOT_URL = "https://gitea.bttf.lan/";
    stateDir = "/storage/gitea";
  };

  # Temporarily set false for creating a user!
  services.gitea.settings.service.DISABLE_REGISTRATION = false;
}