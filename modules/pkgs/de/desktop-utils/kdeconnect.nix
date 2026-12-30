{...}: {
  den.aspects.pkgs.kdeconnect = {
    nixos = {
      programs.kdeconnect.enable = true;

      networking.firewall = let
        portRange = {
          from = 1714;
          to = 1764;
        };
      in {
        allowedTCPPortRanges = [portRange];
        allowedUDPPortRanges = [portRange];
      };
    };
  };
}
