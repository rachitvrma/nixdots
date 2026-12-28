{ inputs, me, ... }:
{
  flake.nixosModules.agenix =
    { pkgs, ... }:
    {
      imports = [ inputs.agenix.nixosModules.default ];

      environment.systemPackages = [
        inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];

      # Secrets are encrypted to the user's ssh key (see secrets/secrets.nix).
      age.identityPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
    };
}
