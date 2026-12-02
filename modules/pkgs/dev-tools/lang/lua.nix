{...}: {
  dev-tools.lua = {
    provides.to-hosts.nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        lua
        lua-language-server

        luau
        luau-lsp
      ];
    };
  };
}
