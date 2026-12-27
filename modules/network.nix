{
  config,
  pkgs,
  inputs,
  ...
}:

{
  # Enable networking
  networking.networkmanager = {
    enable = true;
    plugins = with pkgs; [
      networkmanager-openconnect
    ];
  };

  networking.wireless.enable = true; # Enables wireless support via wpa_supplicant.
  services.resolved.enable = true;
  networking.nameservers = [ "1.1.1.1#cloudflare-dns.com" ];

  # Open ports in the firewall.
  #networking.firewall.allowedTCPPorts = [ ];
  # Or disable the firewall altogether.
  networking.firewall.enable = true;

  networking.nftables.enable = true;
  services.firewalld = {
    enable = true;
    # Optional for NetworkManager, block inbound connections for new/public/untrusted WiFi connections
    settings.DefaultZone = "drop";
  };

  services.tailscale = {
    enable = true;
  };

  services.mullvad-vpn = {
    enable = true;
    gui.enable = true;
  };


  programs.localsend = {
    enable = true;
    openFirewall = true;
  };
}
