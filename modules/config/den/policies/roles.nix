{
  den,
  lib,
  ...
}: {
  den.schema.host.options.roles = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [];
  };

  den.schema.user.includes = [
    ({
      host,
      user,
      ...
    }:
      map (role: den.lib.policy.include den.aspects.${role})
      (builtins.filter (role: den.aspects ? ${role}) host.roles))
  ];
}
