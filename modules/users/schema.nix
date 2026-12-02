{
  lib,
  den,
  ...
}: let
  vcsClass = {
    class,
    aspect-chain,
  }:
    den.batteries.forward {
      each = ["git" "jujutsu"];
      fromClass = _: "vcsSettings";
      intoClass = _: "homeManager";
      intoPath = item: ["programs" item "settings"];
      fromAspect = _: lib.head aspect-chain;
      guard = {config, ...}: item: lib.mkIf (config.programs.${item}.enable);
      adaptArgs = lib.id;
    };
in {
  den.aspects.vcs-athereo = {
    vcsSettings = {
      user.email = "athereoandromeda@gmail.com";
      user.name = "Athereo";
    };
  };

  den.schema.user.includes = [
    ({ssh-keys, ...}: {user.openssh.authorizedKeys.keyFiles = ssh-keys;})
    vcsClass
  ];
}
