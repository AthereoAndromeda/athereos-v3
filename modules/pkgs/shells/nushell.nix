{
  den,
  lib,
  ...
}: {
  den.aspects.pkgs.shells.nushell = {
    includes = [den.aspects.pkgs.shells];

    provides.to-users.user = {pkgs, ...}: {
      shell = pkgs.nushell;
    };

    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = [pkgs.nushell];
      environment.shells = [pkgs.nushell];
      environment.pathsToLink = ["/share/nushell"];
    };

    provides.to-users.homeManager = {
      host,
      config,
      pkgs,
      ...
    }: {
      home.shell.enableNushellIntegration = true;
      home.shellAliases."nushell" = "nu";

      programs.nushell =
        {
          enable = true;
          environmentVariables = config.home.sessionVariables;
          # loadSessionVariables = lib.mkIf (host.channel == "nixos-unstable") true;

          settings = {
            edit_mode = "helix";
          };

          shellAliases = {
            ll = "ls -l";
          };

          # FIX: Does not work if in configFile
          envFile.text = ''
            just --completions nushell | save -f ~/.just.nu
            pay-respects nu --alias f | save -f ~/.cache/r.nu
          '';

          configFile.text = ''
            source ~/.just.nu
            source ~/.cache/r.nu
          '';
          # zoxide init nushell | save -f ~/.zoxide.nu
          # source ~/.zoxide.nu
          # navi widget nushell | save -f ~/.cache/.navi.nu
          # source ~/.cache/.navi.nu

          plugins = with pkgs.nushellPlugins; [
            # polars
            # query
          ];
        }
        // lib.optionalAttrs (host.channel == "nixos-unstable") {
          loadSessionVariables = true;
        };
    };

    persist.home.config.files = ["nushell/history.txt"];
  };
}
