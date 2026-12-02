{...}: {
  dev-tools.devenv = {
    persist.home.data.directories = ["devenv"];

    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = [pkgs.devenv];
    };

    homeManager = {
      programs.devenv.enable = true;
      programs.devenv.enableNushellIntegration = true;
    };
  };
}
