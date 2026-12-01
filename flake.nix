{
  description = "NixOS config flaked";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  home-manager = {
    url = "github:nix-community/home-manager/release-26.11";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  nixos-generators = {
    url = "github:nix-community/nixos-generators";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  disko = {
    url = "github:nix-community/disko";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  agenix = {
    url = "github:ryantm/agenix";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  lanzaboote = {
    url = "github:nix-community/lanzaboote/v1.1.0";
    inputs.nixpkgs.follows = "nixpkgs";
  };
};

outputs = { self, nixpkgs, home-manager, disko, agenix, lanzaboote, nixos-generators, ... }:
#################################################################################

############### Virtual Machines ################################################
let
  flserver = { platformModules }:
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/sudo.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/desktop/xfce4.nix
        ./modules/desktop/fonts.nix
        ./modules/services/avahi.nix
        ./modules/services/pipewire.nix
        ./modules/services/ssh.nix
        ./modules/services/xrdp.nix
        ./modules/services/zsh.nix
        ./modules/services/zabbixclient.nix
        ./modules/users/ronald.nix
        ./vms/flserver/agenix-deploy.nix
        ./vms/flserver/homemanager.nix
        ./vms/flserver/network.nix
        home-manager.nixosModules.home-manager
        agenix.nixosModules.default
      ] ++ platformModules;
    };

  test = { platformModules }:
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix    
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/sudo.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/services/ssh.nix
        ./modules/services/zsh.nix
        ./modules/users/ronald.nix
        ./vms/test/agenix-deploy.nix
        ./vms/test/homemanager.nix
        ./vms/test/network.nix
        home-manager.nixosModules.home-manager
        agenix.nixosModules.default
      ] ++ platformModules;
    };

  jellyfin = { platformModules }:
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix        
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/sudo.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/services/jellyfin.nix
        ./modules/services/sambaclient.nix
        ./modules/services/ssh.nix
        ./modules/services/zsh.nix
        ./modules/services/zabbixclient.nix
        ./modules/users/ronald.nix
        ./vms/jellyfin/agenix-deploy.nix
        ./vms/jellyfin/homemanager.nix
        ./vms/jellyfin/iscsi.nix
        ./vms/jellyfin/network.nix
        home-manager.nixosModules.home-manager
        agenix.nixosModules.default
      ] ++ platformModules;
    };

  nextcloud = { platformModules }:
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix      
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/sudo.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/services/nextcloud.nix
        ./modules/services/ssh.nix
        ./modules/services/zsh.nix
        ./modules/services/zabbixclient.nix
        ./modules/users/ronald.nix
        ./vms/nextcloud/agenix-deploy.nix
        ./vms/nectcloud/homemanager.nix
        ./vms/nextcloud/network.nix
        home-manager.nixosModules.home-manager
        agenix.nixosModules.default
      ] ++ platformModules;
    };
  
  outatime = { platformModules }:
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/sudo.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/services/podman.nix
        ./modules/services/ssh.nix
        ./modules/services/zsh.nix
        ./modules/services/zabbixclient.nix
        ./modules/users/ronald.nix
        ./vms/outatime/agenix-deploy.nix
        ./vms/outatime/homemanager.nix
        ./vms/outatime/network.nix
        home-manager.nixosModules.home-manager
        agenix.nixosModules.default
      ] ++ platformModules;
    };

  transmission = { platformModules }:
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/sudo.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/services/ssh.nix
        ./modules/services/transmission.nix
        ./modules/services/zsh.nix
        ./modules/services/zabbixclient.nix
        ./modules/services/sambaclient.nix
        ./modules/users/ronald.nix
        ./vms/transmission/agenix-deploy.nix
        ./vms/transmission/homemanager.nix
        ./vms/transmission/network.nix
        home-manager.nixosModules.home-manager
        agenix.nixosModules.default        
      ] ++ platformModules;
    };

  # forgejo = { platformModules }:
  #   nixpkgs.lib.nixosSystem {
  #     system = "x86_64-linux";

  #     modules = [
  #       ./modules/core/systemdboot.nix
  #       #./modules/core/systemstate.nix
  #       ./modules/core/oldsystemstate.nix
  #       ./modules/core/common.nix
  #       ./modules/core/enable-flakes.nix
  #       ./modules/core/sudo.nix
  #       ./modules/core/timezone.nix
  #       ./modules/core/unfree.nix
  #       ./modules/services/forgejo.nix
  #       ./modules/services/ssh.nix
  #       ./modules/services/zsh.nix
  #       ./modules/users/ronald.nix
  #       ./vms/forgejo/agenix-deploy.nix
  #       ./vms/forgejo/homemanager.nix
  #       ./vms/forgejo/iscsi.nix
  #       ./vms/forgejo/network.nix
  #       home-manager.nixosModules.home-manager
  #       agenix.nixosModules.default        
  #     ] ++ platformModules;
  #   };

  gitea = { platformModules }:
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./modules/core/systemdboot.nix
        ./modules/core/systemstate.nix
        #./modules/core/oldsystemstate.nix
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/sudo.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        #./modules/services/gitea.nix
        ./modules/services/ssh.nix
        ./modules/services/zsh.nix
        ./modules/users/ronald.nix
        ./vms/gitea/agenix-deploy.nix
        ./vms/gitea/homemanager.nix
        ./vms/gitea/iscsi.nix
        ./vms/gitea/network.nix
        home-manager.nixosModules.home-manager
        agenix.nixosModules.default        
      ] ++ platformModules;
    };

  zabbix = { platformModules }:
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/sudo.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/services/ssh.nix
        ./modules/services/zabbixserver.nix
        ./modules/services/zsh.nix
        ./modules/users/ronald.nix
        ./vms/zabbix/agenix-deploy.nix
        ./vms/zabbix/homemanager.nix
        ./vms/zabbix/network.nix
        home-manager.nixosModules.home-manager
        agenix.nixosModules.default        
        ] ++ platformModules;
    };
in
{
#################################################################################

############### Dev shells ######################################################
  devShells.x86_64-linux.ipxe =
    import ./devshells/ipxe.nix {
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    };

#################################################################################

############### PVE LXC module ##################################################
packages.x86_64-linux.nixos-pve-lxc =
  nixos-generators.nixosGenerate {
    system = "x86_64-linux";
    format = "proxmox-lxc";
    modules = [
      ./containers/pvelxc/configuration.nix
    ];
  };
#################################################################################

############### Output modules ##################################################
nixosConfigurations = {
  pxeinstaller =
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        "${nixpkgs}/nixos/modules/installer/netboot/netboot-minimal.nix"
        ./installers/pxeinstaller/configuration.nix
        ./modules/services/qemu-guest-agent.nix
        ./modules/services/incus-agent.nix
      ];
    };

  isoinstaller =
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        "${nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"
        ./installers/isoinstaller/configuration.nix
        ./modules/services/qemu-guest-agent.nix
        ./modules/services/incus-agent.nix
        disko.nixosModules.disko
      ];
    };

  livexfce =
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        "${nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"
        ./liveenv/xfcelive/configuration.nix
        ./modules/services/qemu-guest-agent.nix
        ./modules/services/incus-agent.nix
        disko.nixosModules.disko
      ];
    };
#################################################################################

############### Virtul Machine platform specific ################################
    flserver-qemu = flserver {
      platformModules = [
        ./modules/services/qemu-guest-agent.nix
        ./vms/flserver/disk.nix
        disko.nixosModules.disko
      ];
    };

    flserver-incus = flserver {
      platformModules = [
        ./modules/services/incus-agent.nix
        ./modules/core/incus.nix
      ];
    };

    test-qemu = test {
      platformModules = [
        ./modules/services/qemu-guest-agent.nix
        ./vms/test/disk.nix
        disko.nixosModules.disko
      ];
    };

    test-incus = test {
      platformModules = [
        ./modules/services/incus-agent.nix
        ./modules/core/incus.nix
      ];
    };

    jellyfin-qemu = jellyfin {
      platformModules = [
        ./modules/services/qemu-guest-agent.nix
        ./vms/jellyfin/disk.nix
        disko.nixosModules.disko
      ];
    };

    jellyfin-incus = jellyfin {
      platformModules = [
        ./modules/services/incus-agent.nix
        ./modules/core/incus.nix
      ];
    };

    nextcloud-qemu = nextcloud {
      platformModules = [
        ./modules/services/qemu-guest-agent.nix
        ./vms/nextcloud/disk.nix
        disko.nixosModules.disko
      ];
    };

    nextcloud-incus = nextcloud {
      platformModules = [
        ./modules/services/incus-agent.nix
        ./modules/core/incus.nix
      ];
    };

    outatime-qemu = outatime {
      platformModules = [
        ./modules/services/qemu-guest-agent.nix
        ./vms/outatime/disk.nix
        disko.nixosModules.disko
      ];
    };

    outatime-incus = outatime {
      platformModules = [
        ./modules/services/incus-agent.nix
        ./modules/core/incus.nix
      ];
    };

    transmission-qemu = transmission {
      platformModules = [
        ./modules/services/qemu-guest-agent.nix
        ./vms/transmission/disk.nix
        disko.nixosModules.disko
      ];
    };

    transmission-incus = transmission {
      platformModules = [
        ./modules/services/incus-agent.nix
        ./modules/core/incus.nix
      ];
    };

    # forgejo-qemu = forgejo {
    #   platformModules = [
    #     ./modules/services/qemu-guest-agent.nix
    #     ./vms/forgejo/disk.nix
    #     disko.nixosModules.disko
    #   ];
    # };

    # forgejo-incus = forgejo {
    #   platformModules = [
    #     ./modules/services/incus-agent.nix
    #     ./modules/core/incus.nix
    #   ];
    # };

    gitea-qemu = gitea {
      platformModules = [
        ./modules/services/qemu-guest-agent.nix
        ./vms/gitea/disk.nix
        disko.nixosModules.disko
      ];
    };

    gitea-incus = gitea {
      platformModules = [
        ./modules/services/incus-agent.nix
        ./modules/core/incus.nix
      ];
    };

    zabbix-qemu = zabbix {
      platformModules = [
        ./modules/services/qemu-guest-agent.nix
        ./vms/zabbix/disk.nix
        disko.nixosModules.disko
      ];
    };

    zabbix-incus = zabbix {
      platformModules = [
        ./modules/services/incus-agent.nix
        ./modules/core/incus.nix
      ];
    };
#################################################################################

############### Bare metal machines #############################################
  marty =
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./certs/certs.nix
        ./modules/core/binfmt.nix
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/i2c.nix
        ./modules/core/sudo.nix
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/desktop/fonts.nix
        ./modules/desktop/gnome-keyring.nix
        ./modules/desktop/sway.nix
        ./modules/display-manager/greetd.nix
        ./modules/hardware/bluetooth.nix
        ./modules/services/1password.nix
        ./modules/services/avahi.nix
        ./modules/services/docker.nix
        ./modules/services/libvirt.nix
        ./modules/services/nfsclient.nix
        ./modules/services/pipewire.nix
        ./modules/services/printing.nix
        ./modules/services/sabnzbd.nix
        ./modules/services/virt-manager.nix
        ./modules/services/zsh.nix
        ./modules/users/ronald.nix
        ./hosts/marty/configuration.nix
        ./hosts/marty/disk.nix
        home-manager.nixosModules.home-manager
        disko.nixosModules.disko
        agenix.nixosModules.default        
        ];
      };

  biff =
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./certs/certs.nix
        ./modules/core/binfmt.nix
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/i2c.nix
        ./modules/core/sudo.nix
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/desktop/fonts.nix
        ./modules/desktop/gnome-keyring.nix
        ./modules/desktop/sway.nix
        ./modules/display-manager/greetd.nix        
        ./modules/hardware/bluetooth.nix
        ./modules/services/1password.nix
        ./modules/services/avahi.nix
        ./modules/services/docker.nix
        ./modules/services/ifuse.nix
        ./modules/services/libvirt.nix
        ./modules/services/nfsclient.nix
        ./modules/services/pipewire.nix
        ./modules/services/printing.nix
        ./modules/services/tftpd.nix
        ./modules/services/virt-manager.nix
        ./modules/services/wireguard.nix
        ./modules/services/zsh.nix
        ./modules/users/ronald.nix
        ./hosts/biff/configuration.nix
        ./hosts/biff/disk.nix
        home-manager.nixosModules.home-manager
        disko.nixosModules.disko
        agenix.nixosModules.default
        lanzaboote.nixosModules.lanzaboote
        ];
      };

  werkplaats =
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./certs/certs.nix
        ./modules/core/binfmt.nix
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/sudo.nix
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/desktop/fonts.nix
        ./modules/desktop/gnome-keyring.nix
        ./modules/desktop/sway.nix
        ./modules/display-manager/greetd.nix        
        ./modules/services/1password.nix 
        ./modules/services/docker.nix
        ./modules/services/libvirt.nix
        ./modules/services/pipewire.nix
        ./modules/services/printing.nix
        ./modules/services/virt-manager.nix
        ./modules/services/wireguard.nix
        ./modules/services/zsh.nix
        ./modules/users/ronald.nix
        ./hosts/werkplaats/configuration.nix
        ./hosts/werkplaats/disk.nix
        home-manager.nixosModules.home-manager
        disko.nixosModules.disko
        agenix.nixosModules.default
        ];
      };

  debbie =
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/desktop/plasma.nix
        ./modules/display-manager/sddm.nix
        ./modules/hardware/bluetooth.nix
        ./modules/services/1password.nix
        ./modules/services/avahi.nix
        ./modules/services/onedrive.nix
        ./modules/services/pipewire.nix
        ./modules/services/printing.nix
        ./modules/users/debbie.nix
        ./hosts/debbie/configuration.nix
        ./hosts/debbie/disk.nix
        home-manager.nixosModules.home-manager
        disko.nixosModules.disko
        agenix.nixosModules.default
        ];
      };
  
  strickland =
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./modules/core/binfmt.nix
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/sudo.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/hardware/zfs.nix
        ./modules/services/incus.nix
        ./modules/services/ssh.nix
        ./modules/services/zsh.nix
        ./modules/services/zabbixclient.nix
        ./modules/users/ronald.nix
        ./hosts/strickland/configuration.nix
        ./hosts/strickland/disk.nix
        home-manager.nixosModules.home-manager
        disko.nixosModules.disko
        agenix.nixosModules.default
        ];
      };

  doc =
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      
      specialArgs = {
        inherit agenix;
      };
      
      modules = [
        ./modules/core/systemdboot.nix
        #./modules/core/systemstate.nix
        ./modules/core/oldsystemstate.nix
        ./modules/core/common.nix
        ./modules/core/enable-flakes.nix
        ./modules/core/sudo.nix
        ./modules/core/timezone.nix
        ./modules/core/unfree.nix
        ./modules/hardware/zfs.nix
        ./modules/services/iscsitarget.nix
        ./modules/services/nfsserver.nix
        ./modules/services/sambaserver.nix
        ./modules/services/ssh.nix
        ./modules/services/zsh.nix
        ./modules/services/zabbixclient.nix
        ./modules/users/ronald.nix
        ./modules/users/debbie.nix
        ./hosts/doc/configuration.nix
        ./hosts/doc/disk.nix
        home-manager.nixosModules.home-manager
        disko.nixosModules.disko
        agenix.nixosModules.default
        ];
      };
    };
  };
}
