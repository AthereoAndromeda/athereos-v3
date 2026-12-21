{...}: {
  den.aspects.disk.nixos = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      smartmontools
      gnome-disk-utility
    ];
  };
}
