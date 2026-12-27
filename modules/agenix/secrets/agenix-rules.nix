let
  krish = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPBZHwuaC6GIpTPk8rpxK/GStQJ1bIB8vvkHSHALPufh";
in
{
  "ytmusic-client-id.age".publicKeys = [ krish ];
  "ytmusic-client-secret.age".publicKeys = [ krish ];
  "miniflux-admin.age".publicKeys = [ krish ];
}
