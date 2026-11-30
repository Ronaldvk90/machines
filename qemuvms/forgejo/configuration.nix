{ config, pkgs, lib, modulesPath, ... }:

{
############### iscsi ######################
   boot.kernelModules = [ "iscsi_tcp" ];
   
   services.openiscsi = {
    enable = true;
    name = "iqn.2026-11.lan.bttf:forgejo";
    discoverPortal = "10.10.10.3";
  };
 
  systemd.services.iscsi-login-forgejo = {
    description = "Login to iSCSI target forgejo";
    after = [ "network.target" "iscsid.service" ];
    wants = [ "iscsid.service" ];
    serviceConfig = {
      ExecStartPre = "${pkgs.openiscsi}/bin/iscsiadm -m discovery -t sendtargets -p 10.10.10.3";
      ExecStart = "${pkgs.openiscsi}/bin/iscsiadm -m node -T iqn.2026-11.lan.bttf:forgejo  -p 10.10.10.3 --login";
      ExecStop = "${pkgs.openiscsi}/bin/iscsiadm -m node -T iqn.2026-11.lan.bttf:forgejo  -p 10.10.10.3 --logout";
      Restart = "on-failure";
      RemainAfterExit = true;
    };
    wantedBy = [ "multi-user.target" ];
  };

  fileSystems."/home/ronald/forgejo" = {
    device = "/dev/disk/by-uuid/58f51279-545a-4d17-8a3a-bdc5f267fe81";
    fsType = "ext4";
    options = [ "_netdev" "nofail" ];
  };
##################################################

  home-manager.users.ronald = import ../../home/ronald/server.nix;
  
  networking = {
    usePredictableInterfaceNames = false;
    hostName = "forgejo";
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
        "10.10.10.15/24"
        "fd42:4242:4242:1::15/64"  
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
 
############# SSH host key deployment ############
  age.secrets."ssh_host_ed25519_key" = {
    file = ./ssh_host_ed25519_key.age;
    path = "/etc/ssh/ssh_host_ed25519_key";
  };

  age.secrets."ssh_host_rsa_key" = {
    file = ./ssh_host_rsa_key.age;
    path = "/etc/ssh/ssh_host_rsa_key";
  };
##################################################

############# Forgejo admin password #############
  age.secrets."forgejo-admin-password" = {
    file = ./forgejo_admin_password.age;
    owner = "forgejo";
    group = "forgejo";
    mode = "0400";
  };
##################################################

  system.stateVersion = "26.05";
}