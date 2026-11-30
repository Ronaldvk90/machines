{ config, pkgs, lib, ... }:

{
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
}
