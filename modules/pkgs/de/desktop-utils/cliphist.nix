{...}: {
  den.aspects.desktop.cliphist = {
    nixos = {pkgs, ...}: {
      environment.systemPackages = [pkgs.wl-clipboard];
    };

    provides.to-users.homeManager.services.cliphist.enable = true;
  };
}
