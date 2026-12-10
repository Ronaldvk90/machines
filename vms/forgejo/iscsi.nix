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
      ExecStart = "${pkgs.openiscsi}/bin/iscsiadm -m node -T iqn.2026-11.lan.bttf:forgejofiles  -p 10.10.10.3 --login";
      ExecStop = "${pkgs.openiscsi}/bin/iscsiadm -m node -T iqn.2026-11.lan.bttf:forgejofiles  -p 10.10.10.3 --logout";
      Restart = "on-failure";
      RemainAfterExit = true;
    };
    wantedBy = [ "multi-user.target" ];
  };

  fileSystems."/forgejo" = {
    device = "/dev/disk/by-uuid/06e750c5-a811-4cdd-8e0a-5d14e5fa5e80";
    fsType = "ext4";
    options = [ "_netdev" "nofail" ];
  };
}