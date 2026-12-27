{
  flake.nixosModules.miniflux =
    { config, ... }:
    {
      age.secrets.miniflux-admin = {
        file = ./agenix/secrets/miniflux-admin.age;
      };

      services.miniflux = {
        enable = true;
        adminCredentialsFile = config.age.secrets.miniflux-admin.path;
        config = {
          LISTEN_ADDR = "127.0.0.1:8080";
          POLLING_FREQUENCY = "60"; # minutes between feed refreshes
          CLEANUP_ARCHIVE_READ_DAYS = "30";
        };
      };
    };
}
