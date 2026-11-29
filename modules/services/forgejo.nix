{ lib, config, ... }:

let
  inherit (lib.lists) head;
  cfg = config.services.forgejo;
  srv = cfg.settings.server;
in
{
  services.forgejo = {
    enable = true;

    database.type = "postgres";

    # Enable support for Git Large File Storage
    lfs.enable = true;

    settings = {
      server = {
        DOMAIN = "forgejo.bttf.lan";
        # Remove the port from URLs in the web UI.
        ROOT_URL = "https://${srv.DOMAIN}/";
        HTTP_PORT = 3000;
        SSH_PORT = head config.services.openssh.ports;
      };

      # Disable registration after creating the admin user.
      service.DISABLE_REGISTRATION = true;

      # Add support for Actions, based on act.
      actions = {
        ENABLED = true;
        DEFAULT_ACTIONS_URL = "github";
      };
    };
  };

  services.nginx = {
    virtualHosts.${srv.DOMAIN} = {
      forceSSL = true;
      enableACME = true;

      extraConfig = ''
        client_max_body_size 512M;
      '';

      locations."/".proxyPass =
        "http://localhost:${toString srv.HTTP_PORT}";
    };
  };

  age.secrets.forgejo-admin-password = {
    file = ./forgejo-admin-password.age;
    owner = "forgejo";
    mode = "0400";
  };

  systemd.services.forgejo.preStart =
    let
      adminCmd = "${lib.getExe cfg.package} admin user";
      pwd = config.age.secrets.forgejo-admin-password;
      user = "ronald";
    in
    ''
      ${adminCmd} create \
        --admin \
        --email "root@localhost" \
        --username ${user} \
        --password "$(tr -d '\n' < ${pwd.path})" || true

      # Uncomment this line to change the password of an existing admin user.
      # ${adminCmd} change-password \
      #   --username ${user} \
      #   --password "$(tr -d '\n' < ${pwd.path})" || true
    '';
}