{
  den,
  hardware,
  ...
}: {
  den.aspects.athereo = {
    includes =
      [
        hardware.printing
      ]
      ++ (with den.batteries; [
        define-user
        primary-user
      ])
      ++ (with den.aspects; [
        vcs-athereo
        xremap
        xdg-utils
        virtualisation
        de.niri
        pkgs.waydroid
        pkgs.zen-browser
        pkgs.chromium
        pkgs.localsend
        pkgs.shells
        pkgs.socials
        pkgs.media-tools
        pkgs.productivity-tools
        pkgs.hyfetch
        pkgs.motrix
        pkgs.espanso
        security.tor
        security.sops
        security.kryptor
        security.rns
        security.cert
        scripts.find-desktop
      ]);

    excludes = [
      # Uses Noctalia's polkit
      den.aspects.security.polkit
    ];

    # Provided by den.batteries.os-user
    user = {
      hashedPasswordFile = "/persist/password/athereo";
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "audio"
        "networkmanager"
        "video"
        "render"
        "cdrom"
        "adm"
        "input"
        "libvirtd"
        "dialout"
        "uucp"
      ];
    };

    homeManager = import ./_homeManager.nix;
    provides.to-hosts.nixos = import ./_nixos.nix;

    persist.home.files = [".face"];
  };
}
