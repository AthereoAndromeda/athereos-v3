{den, ...}: {
  den.aspects.pkgs.cli-tools = {
    includes = with den.aspects; [
      pkgs.fastfetch
      pkgs.pay-respects
      pkgs.carapace
      pkgs.upmd
    ];

    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        powertop
        ripgrep
        fd
        xh
        fzf
        sttr
        wget
        jq
        file
        dust
        procs
        mtr
        dig
        kalker
        fend
      ];
    };
  };
}
