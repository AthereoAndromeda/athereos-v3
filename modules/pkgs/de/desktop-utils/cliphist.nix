{...}: {
  den.aspects.desktop.cliphist = {
    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = [pkgs.wl-clipboard-rs];
    };

    homeManager.services.cliphist.enable = true;
  };
}
