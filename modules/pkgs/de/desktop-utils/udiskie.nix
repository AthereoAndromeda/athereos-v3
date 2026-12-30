{...}: {
  den.aspects.pkgs.udiskie = {
    nixos = {pkgs, ...}: {
      environment.systemPackages = [pkgs.udiskie];

      services.udisks2 = {
        enable = true;
        mountOnMedia = true;
      };
    };
  };
}
