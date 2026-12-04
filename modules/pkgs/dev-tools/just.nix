{den, ...}: {
  dev-tools.just = den.aspects.pkgs.just;

  den.aspects.pkgs.just = {
    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = [pkgs.just pkgs.just-lsp];
    };

    provides.to-users.homeManager = {
      home.shellAliases."j" = "just";
    };
  };
}
