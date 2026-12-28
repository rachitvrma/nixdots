let
  krish = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPBZHwuaC6GIpTPk8rpxK/GStQJ1bIB8vvkHSHALPufh";
  nixpavilion = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICrahbarBk/n/KpFe4DvFq32QB3kYurLPJaH4dHjdWPl root@nixpavilion";
  systems = [ nixpavilion ];
in
{
  "miniflux-admin.age".publicKeys = [ krish ] ++ systems;
}
