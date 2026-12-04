{
  inputs,
  gaming,
  ...
}: {
  imports = [(inputs.den.namespace "gaming" false)];

  den.aspects.gaming = {
    includes = [
      gaming.base
      gaming.lutris
      gaming.steam
    ];
  };

  gaming.base = {
    user.extraGroups = ["gamemode"];

    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        wineWow64Packages.full
        winetricks
      ];

      programs.gamemode.enable = true;
      programs.gamescope = {
        enable = true;
        capSysNice = false;
      };

      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };
    };
  };
}
