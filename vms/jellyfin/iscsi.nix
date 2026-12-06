{ config, pkgs, lib, ... }:

{
   boot.kernelModules = [ "iscsi_tcp" ];
   
   services.openiscsi = {
    enable = true;
    name = "iqn.2026-11.lan.bttf:jellyfin";
    discoverPortal = "10.10.10.3";
  };
 
  systemd.services.iscsi-login-jellyfin = {
    description = "Login to iSCSI target jellyin database";
    after = [ "network.target" "iscsid.service" ];
    wants = [ "iscsid.service" ];
    serviceConfig = {
      ExecStartPre = "${pkgs.openiscsi}/bin/iscsiadm -m discovery -t sendtargets -p 10.10.10.3";
      ExecStart = "${pkgs.openiscsi}/bin/iscsiadm -m node -T iqn.2026-11.lan.bttf:doc  -p 10.10.10.3 --login";
      ExecStop = "${pkgs.openiscsi}/bin/iscsiadm -m node -T iqn.2026-11.lan.bttf:doc  -p 10.10.10.3 --logout";
      Restart = "on-failure";
      RemainAfterExit = true;
    };
    wantedBy = [ "multi-user.target" ];
  };

  fileSystems."/mnt/jellyfin" = {
    device = "/dev/disk/by-uuid/9064a950-12d8-469e-b33d-36ca1fe12572";
    fsType = "ext4";
    options = [ "_netdev" "nofail" ];
  };
}