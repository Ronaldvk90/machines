{ config, pkgs, ... }:

{
  virtualisation.docker.enable = true;

  virtualisation.oci-containers.containers.agentdvr = {
    image = "ispysoftware/agentdvr:latest";
    autoStart = true;
    extraOptions = [
      "--net=host" # Helps with ONVIF/camera discovery and WebRTC/relay ports
    ];
    environment = {
      PUID = "1000";
      PGID = "1000";
      AGENTDVR_WEBUI_PORT = "8090";
      TZ = "Europe/Amsterdam";
    };
    volumes = [
      "/var/lib/agentdvr/config:/AgentDVR/Media/XML"
      "/var/lib/agentdvr/recordings:/AgentDVR/Media/WebServerRoot/Media"
      "/var/lib/agentdvr/models:/AgentDVR/Media/Models"
      "/var/lib/agentdvr/commands:/AgentDVR/Commands"
    ];
  };
}