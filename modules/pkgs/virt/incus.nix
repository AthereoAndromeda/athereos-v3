{...}: {
  den.aspects.virtualisation.incus = {
    provides.to-hosts.nixos = {
      virtualisation.incus = {
        enable = true;
        ui.enable = true;
      };

      user.extraGroups = ["incus-admin"];
    };
  };
}
