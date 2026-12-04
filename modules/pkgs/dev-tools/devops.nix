{
  den,
  dev-tools,
  ...
}: {
  den.aspects.devops = {
    includes =
      [
        dev-tools.devenv
        dev-tools.direnv
        dev-tools.embedded
        dev-tools.just
        dev-tools.utils
        dev-tools.zellij
        dev-tools.jujutsu

        dev-tools.python
        dev-tools.julia
        dev-tools.lua
      ]
      ++ (with den.aspects; [
        pkgs.yazi
        pkgs.just
        pkgs.zoxide
        pkgs.starship
      ]);
  };

  den.aspects.embedded-dev = {
    includes = [
      den.aspects.udev.probe-rs
    ];
  };
}
