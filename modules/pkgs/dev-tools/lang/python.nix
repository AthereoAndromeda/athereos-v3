{...}: {
  dev-tools.python = {
    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = [pkgs.python3];
    };
  };
}
