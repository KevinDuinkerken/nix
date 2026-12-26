{
  flake.modules.nixos.systemd-networkd = {
    networking = {
      dhcpcd.enable = false;
      networkmanager.enable = false;
      useDHCP = false;
    };

    services.resolved = {
      enable = true;

      settings.Resolve = {
        FallbackDNS = [ ];
        LLMNR = false;
        MulticastDNS = false;
      };
    };

    systemd.network = {
      enable = true;

      networks."10-ethernet" = {
        matchConfig.Name = "en*";

        networkConfig.DHCP = "ipv4";

        dhcpV4Config = {
          ClientIdentifier = "mac";
          RouteMetric = 100;
          UseDNS = true;
        };
      };
    };
  };
}
