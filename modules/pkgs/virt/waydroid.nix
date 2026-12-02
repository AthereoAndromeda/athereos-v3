{...}: {
  den.aspects.pkgs.waydroid = {
    provides.to-hosts.nixos = {...}: {
      virtualisation.waydroid = {
        enable = true;
      };
    };
  };
}
