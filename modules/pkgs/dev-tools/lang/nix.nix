{...}: {
  dev-tools.nix = {
    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        alejandra
        nixd
        nix-search-cli
      ];

      # programs.nix-index.enable = true;
      programs.command-not-found.enable = true;
    };

    homeManager = {
      programs.nix-index = {
        enable = true;
        enableNushellIntegration = true;
      };
    };

    persist.home.cache.directories = [
      "nix-index"
    ];
  };
}
