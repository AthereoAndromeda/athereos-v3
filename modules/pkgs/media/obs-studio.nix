{...}: {
  den.aspects.pkgs.obs-studio.provides.to-hosts.nixos = {
    programs.obs-studio = {
      enable = true;
      enableVirtualCamera = true;
    };
  };
}
