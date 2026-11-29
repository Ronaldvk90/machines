{ config, pkgs, lib, modulesPath, ... }:

{
  home-manager.users.ronald = import ../../home/ronald/server.nix;
  
  # environment.systemPackages = with pkgs; [
  #   cifs-utils
  # ];

  # fileSystems."/mnt/forgejo" = {
  #   device = "//10.10.10.3/forgejo";
  #   fsType = "cifs";
  #   options = [ "credentials=/run/agenix/ronaldNasCredentials" "x-systemd.automount" "auto" "uid=1000" "gid=100" "file_mode=0777" "dir_mode=0777" ];
  # };
  
  environment.systemPackages = with pkgs; [
    nfs-utils
  ];

  fileSystems."/mnt/forgejo" = {
    device = "10.10.10.3:/storage/forgejo";
    fsType = "nfs4";
    options = [ "x-systemd.automount" ];
  };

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

# ############# Forgejo nas credentials ############  
#   age.secrets.ronaldNasCredentials = {
#     file = ../../secrets/ronald.nas.credentials.age;
#   };
# ##################################################

  system.stateVersion = "26.05";
}