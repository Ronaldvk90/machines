{ config, pkgs, lib, ... }:

{
  networking = {
    usePredictableInterfaceNames = false;
    hostName = "outatime";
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
        "10.10.10.11/24"
        "fd42:4242:4242:1::11/64"  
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