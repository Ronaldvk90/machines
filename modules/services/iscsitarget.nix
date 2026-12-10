{ config, pkgs, lib, ... }:

{
  services.target = {
    enable = true;

    config = {
      storage_objects = [
        {
          dev = "/dev/zvol/storage/jellyfin_database";
          name = "jellyfin_database";
          plugin = "block";
          write_back = true;
        }

        {
          dev = "/dev/zvol/storage/forgejo_files";
          name = "forgejo_files";
          plugin = "block";
          write_back = true;
        }
      ];

      targets = [
        {
          fabric = "iscsi";
          wwn = "iqn.2026-11.lan.bttf:doc";

          tpgs = [
            {
              attributes = {
                authentication = 0;
              };

              luns = [
                {
                  index = 0;
                  storage_object = "/backstores/block/jellyfin_database";
                }
              ];

              portals = [
                {
                  ip_address = "[::0]";
                  iser = false;
                  offload = false;
                  port = 3260;
                }
              ];

              node_acls = [
                {
                  authentication = -1;
                  node_wwn = "iqn.2026-11.lan.bttf:jellyfin";

                  mapped_luns = [
                    {
                      index = 0;
                      tpg_lun = 0;
                      write_protect = false;
                    }
                  ];
                }
              ];
            }
          ];

          parameters = [
            {
              AuthMethod = "CHAP,None";
            }
          ];
        }

        {
          fabric = "iscsi";
          wwn = "iqn.2026-11.lan.bttf:forgejo_files";

          tpgs = [
            {
              attributes = {
                authentication = 0;
              };

              luns = [
                {
                  index = 0;
                  storage_object = "/backstores/block/forgejo_files";
                }
              ];

              portals = [
                {
                  ip_address = "[::0]";
                  iser = false;
                  offload = false;
                  port = 3260;
                }
              ];

              node_acls = [
                {
                  authentication = -1;
                  node_wwn = "iqn.2026-11.lan.bttf:forgejo";

                  mapped_luns = [
                    {
                      index = 0;
                      tpg_lun = 0;
                      write_protect = false;
                    }
                  ];
                }
              ];
            }
          ];

          parameters = [
            {
              AuthMethod = "CHAP,None";
            }
          ];
        }
      ];
    };
  };

  networking.firewall.allowedTCPPorts = [ 3260 ];
}