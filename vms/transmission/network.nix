{ config, pkgs, lib, ... }:

{
  networking = {
    hostName = "transmission";
    usePredictableInterfaceNames = false;
    enableIPv6 = true;
    firewall.enable = false;
    dhcpcd.enable = false;
    useDHCP = false;
    useHostResolvConf = false;
  };

  systemd.network = {
    enable = true;
    networks."50-eth0" = {
      matchConfig.Name = "eth0";
      address = [
        "10.10.10.10/24"
        "fd42:4242:4242:1::10/64"
      ];

      networkConfig = {
        IPv6AcceptRA = true;
        Gateway = [
          "10.10.10.1"
          "fd42:4242:4242:1::1"
        ];

        DNS = [
          "10.10.10.1"
          "fd42:4242:4242:1::1"
        ];
      };
      
      linkConfig = {
        RequiredForOnline = "routable";
      };
    };
  };
}