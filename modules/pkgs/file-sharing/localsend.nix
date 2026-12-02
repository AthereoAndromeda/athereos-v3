{...}: {
  den.aspects.pkgs.localsend = {
    provides.to-hosts.nixos.programs.localsend = {
      enable = true;
      openFirewall = true;
    };
  };
}
