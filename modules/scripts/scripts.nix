{...}: {
  den.aspects.scripts.lenovoctl = {
    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = [
        (pkgs.writeShellScriptBin "lenovoctl" (builtins.readFile ./lenovoctl.sh))
      ];
    };
  };

  den.aspects.scripts.find-desktop = {
    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = [
        (pkgs.nuenv.writeScriptBin {
          name = "find-desktop";
          script = builtins.readFile ./find-desktop.nu;
        })
      ];
    };
  };
}
