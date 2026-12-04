{
  inputs,
  den,
  lib,
  ...
}: {
  den.aspects.kernel = {
    settings = {
      type = lib.mkOption {
        type = lib.types.enum ["default" "cachyos"];
        default = "default";
        description = "Selects which kernel to use";
      };

      variant = lib.mkOption {
        type = lib.types.str;
        default = "latest";
        description = "Kernel variant to use";
      };
    };

    nixpkgs-overlays = _: [inputs.nix-cachyos-kernel.overlays.pinned];

    nixos = {
      host,
      pkgs,
      ...
    }: let
      cfg = host.settings.kernel;
    in {
      nix.settings.substituters = ["https://cache.lantian.pub/lantian"];
      nix.settings.trusted-public-keys = ["lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="];

      boot.kernelPackages =
        if (cfg.type == "cachyos")
        then pkgs.cachyosKernels."linuxPackages-cachyos-${cfg.variant}"
        else pkgs."linuxPackages_${cfg.variant}";
    };
  };

  den.schema.host.includes = [den.aspects.kernel];
}
