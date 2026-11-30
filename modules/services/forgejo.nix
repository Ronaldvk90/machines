{ config, pkgs, lib, ... }:

{
virtualisation.podman = {
    enable = true;
  };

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
        -e USER_UID=1000\
        -e USER_GID=100 \
        -p 3000:3000 \
        -p 2222:22 \
        -v /home/ronald/forgejo:/data \
        -v /etc/localtime:/etc/localtime:ro \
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