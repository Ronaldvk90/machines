{ config, pkgs, lib, ... }:

{
  services.scrutiny = {
    enable = true;

    settings.web.listen = {
      host = "0.0.0.0";
      port = 8080;
    };
  };
  networking.firewall.allowedTCPPorts = [ 8080 ];
}