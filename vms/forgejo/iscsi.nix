{ config, pkgs, lib, ... }:

{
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
}