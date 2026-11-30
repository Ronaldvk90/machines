{ config, pkgs, lib, ... }:

{
systemd.services.forgejo = {
  description = "Podman container-forgejo.service";

  wantedBy = [ "default.target" ];

  wants = [ "network-online.target" ];
  after = [ "network-online.target" ];

  unitConfig.RequiresMountsFor = [ "/home/ronald/forgejo" ];

  serviceConfig = {
    Environment = "PODMAN_SYSTEMD_UNIT=%n";

    Restart = "on-failure";
    TimeoutStopSec = 70;

    ExecStart = ''
      ${pkgs.podman}/bin/podman run \
        --cidfile=%t/%n.ctr-id \
        --cgroups=no-conmon \
        --rm \
        --sdnotify=conmon \
        -d \
        --replace \
        --name forgejo \
        -p 3000:3000 \
        -p 2222:22 \
        -v /var/lib/forgejo:/home/ronald/forgejo \
        codeberg.org/forgejo/forgejo:17
    '';

    ExecStop = ''
      ${pkgs.podman}/bin/podman stop \
        --ignore -t 10 \
        --cidfile=%t/%n.ctr-id
    '';

    ExecStopPost = ''
      ${pkgs.podman}/bin/podman rm \
        -f \
        --ignore -t 10 \
        --cidfile=%t/%n.ctr-id
    '';

    Type = "notify";
    NotifyAccess = "all";
  };
};
}