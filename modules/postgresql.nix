{ lib, ... }:

{
  users.groups.platform_app = { };
  users.users.platform_app = {
    isSystemUser = true;
    group = "platform_app";
  };

  services.postgresql = {
    enable = true;
    enableTCPIP = false;
    settings = {
      listen_addresses = lib.mkForce "";
      unix_socket_directories = "/run/postgresql";
    };

    ensureDatabases = [ "platform" ];
    ensureUsers = [
      {
        name = "platform_app";
        ensureClauses.login = true;
      }
    ];

    # Peer authentication checks the Linux user of the connecting process.
    authentication = lib.mkForce ''
      local all      postgres     peer
      local platform platform_app peer
    '';
  };
}
