{...}: {
  den.aspects.desktop-utils = {
    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        playerctl
        libnotify
        brightnessctl
      ];
    };
  };
}
