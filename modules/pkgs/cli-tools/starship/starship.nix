{lib, ...}: {
  den.aspects.pkgs.starship = {
    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = [pkgs.jj-starship];
    };

    provides.to-users.homeManager = {
      programs.starship = {
        enable = true;
        enableBashIntegration = true;
        enableNushellIntegration = true;
        settings = lib.fromTOML (builtins.readFile ./zerodds-theme.toml);
      };
    };
  };
}
