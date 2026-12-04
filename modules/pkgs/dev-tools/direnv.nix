{...}: {
  dev-tools.direnv = {
    provides.to-users.homeManager = {
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
        enableBashIntegration = true;
        enableNushellIntegration = true;
      };
    };

    persist.home.data.directories = ["direnv"];
  };
}
