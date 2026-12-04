{...}: {
  den.aspects.pkgs.shells = {
    homeManager = {
      programs.bash.enable = true;
      home.shell.enableBashIntegration = true;
    };
  };
}
