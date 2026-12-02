{...}: {
  dev-tools.julia = {
    persist.home.directories = [".julia"];

    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = [pkgs.julia-bin];
    };
  };
}
