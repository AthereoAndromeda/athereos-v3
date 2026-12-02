{...}: {
  den.aspects.security.kryptor = {
    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = [pkgs.kryptor];
    };
  };
}
