{inputs, ...}: {
  imports = [(inputs.den.namespace "dev-tools" false)];

  dev-tools.utils = {
    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        wev
      ];
    };
  };
}
