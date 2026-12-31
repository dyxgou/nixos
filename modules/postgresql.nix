{ lib, ... }:

{
  users.groups.app = { };
  users.users.app = {
    isSystemUser = true;
    group = "app";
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
        name = "app";
        ensureClauses.login = true;
      }
    ];

    # Peer authentication checks the Linux user of the connecting process.
    authentication = lib.mkForce ''
      local all      postgres     peer
      local platform app          peer
    '';
  };
}
