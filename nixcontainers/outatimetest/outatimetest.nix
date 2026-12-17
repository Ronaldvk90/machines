{ config, pkgs, lib, home-manager, agenix, ... }:

{
  containers.outatimetest = {
    autoStart = true;
    enableTun = true;
    additionalCapabilities = [
      "CAP_SYS_ADMIN"
    ];
    privateNetwork = true;
    hostBridge = "br0"; # Specify the bridge name
    localAddress = "10.10.10.121/24";
    localAddress6 = "fd42:4242:4242:1::121/64";

    config = { config, pkgs, lib, ... }: {
      networking = {
        defaultGateway = {
          address = "10.10.10.1";
      };
      
      };
      imports = [
        home-manager.nixosModules.home-manager
        agenix.nixosModules.default
        ../../modules/core/systemstate.nix
        #../../modules/core/oldsystemstate.nix
        ../../modules/core/common.nix
        ../../modules/core/enable-flakes.nix
        ../../modules/core/sudo.nix
        ../../modules/core/timezone.nix
        ../../modules/core/unfree.nix
        ../../modules/services/podman.nix
        ../../modules/services/ssh.nix
        ../../modules/services/zsh.nix
        ../../modules/users/ronald.nix
        ../../nixcontainers/outatimetest/agenix-deploy.nix
      ];
      
      age.secrets."ssh_host_ed25519_key" = {
        file = ./ssh_host_ed25519_key.age;
        path = "/etc/ssh/ssh_host_ed25519_key";
      };

      age.secrets."ssh_host_rsa_key" = {
        file = ./ssh_host_rsa_key.age;
        path = "/etc/ssh/ssh_host_rsa_key";
      };

      home-manager.users.ronald = import ../../home/ronald/server.nix;

      networking = {
        firewall.allowedTCPPorts = [ 22 ];
        useHostResolvConf = lib.mkForce false;
      };
      services.resolved.enable = true;
    };
  };
}