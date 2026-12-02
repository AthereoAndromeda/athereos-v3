{...}: {
  hardware.printing = {
    persist.directories = ["/var/lib/cups"];
    provides.to-users.user.extraGroups = ["lpadmin"];
    provides.to-hosts.nixos = {pkgs, ...}: {
      services.printing = {
        # Enable CUPS to print documents.
        enable = true;
        drivers = with pkgs; [
          gutenprint
          cups-filters
          cups-browsed
          hplip

          # Unfree
          gutenprint-bin
          hplipWithPlugin
        ];
      };

      services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };

      services.ipp-usb.enable = true;
    };
  };
}
