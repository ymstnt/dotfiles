{ pkgs, ... }:

{
  hm.home.packages = with pkgs; [
    proton-lumo
    proton-lumo-code
    proton-vpn
    protonmail-desktop
  ];

  # Configure it with protonmail-bridge --cli
  # Then exit, and systemctl --user enable protonmail-bridge.service
  # systemctl --user start protonmail-bridge.service
  # If needed to reconfigure, systemctl --user stop protonmail-bridge.service
  services.protonmail-bridge = {
    enable = true;
    path = [ pkgs.gnome-keyring ];
  };
}
