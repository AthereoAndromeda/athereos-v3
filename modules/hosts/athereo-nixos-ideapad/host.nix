{
  den,
  hardware,
  inputs,
  remote-build,
  ...
}: {
  den.hosts.x86_64-linux.athereo-nixos-ideapad = {
    settings = {
      kernel = {
        type = "cachyos";
        variant = "latest-lto-x86_64-v3";
      };

      impermanence.persistDevice = "/persist";
    };

    sharedHomePkgs = true;
    roles = ["devops" "embedded-dev" "office" "gaming"];
    users.athereo = {};
  };

  den.aspects.athereo-nixos-ideapad = {
    includes = with den.aspects;
      [
        scripts.lenovoctl
      ]
      ++ [
        remote-build.builder
        hardware.zswap
        hardware.tablet
        hardware.amd
      ];

    ssh-keys.athereo = [./ssh/id_ed25519-athereo.pub];

    nixos = {
      imports = [
        inputs.nixos-hardware.nixosModules.lenovo-ideapad-16ahp9
        ./_configuration.nix
        ./_hardware-configuration.nix
        ./_impermanence.nix
      ];
    };

    provides.to-users = {
      includes = with den.aspects; [
        de.niri
        de.noctalia

        impermanence
        containers.firefly
        containers.freshrss
      ];

      persist.directories = ["/root/.ssh"];
      user.extraGroups = ["lenovoctl" "tss"];
      nixos.users.groups.lenovoctl = {};
    };
  };
}
