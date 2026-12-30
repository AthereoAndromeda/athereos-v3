{
  inputs,
  den,
  lib,
  ...
}: {
  den.aspects.de.noctalia = {
    includes = with den.aspects; [
      noctalia-greeter
      pkgs.kdeconnect
      pkgs.udiskie
    ];

    excludes = [
      # Uses Noctalia's polkit
      den.aspects.security.polkit
    ];

    persist.home.state.directories = ["noctalia"];

    nixos = {
      pkgs,
      config,
      inputs',
      ...
    }: {
      warnings = lib.concatLists [
        (
          lib.optional (!config.services.udisks2.enable)
          "Noctalia plugins require udisks service."
        )

        (
          lib.optional (!config.programs.kdeconnect.enable)
          "Noctalia plugins require KDE Connect."
        )

        (
          lib.optional (!config.services.udev.enable)
          "Udev must be enabled for device rules to work."
        )
      ];

      nix.settings = {
        extra-substituters = ["https://noctalia.cachix.org"];
        extra-trusted-public-keys = ["noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="];
      };

      # nixpkgs.overlays = [inputs.noctalia-v5.overlays.default];
      imports = [inputs.noctalia-v5.nixosModules.default];

      # Use Noctalia's polkit agent
      systemd.user.services.niri-flake-polkit.enable = false;

      environment.systemPackages = with pkgs; [
        noctalia
        glib
        sshfs
        evtest
        python3
      ];

      programs.noctalia = {
        enable = true;
        package = inputs'.noctalia-v5.packages.default;
        recommendedServices.enable = true;
      };
    };

    homeManager = {inputs', ...}: {
      imports = [inputs.noctalia-v5.homeModules.default];

      programs.noctalia = {
        enable = true;
        package = inputs'.noctalia-v5.packages.default;
        settings = ./noctalia-config.toml;
      };
    };
  };
}
