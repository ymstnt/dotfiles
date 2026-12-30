{ pkgs, ... }:

{
  virtualisation.docker.enable = true;
  users.users.ymstnt.extraGroups = [ "docker" ];
  
  hm = {
    home.packages = with pkgs; [
      unstable.winboat
      freerdp
      gnomeExtensions.boatman-winboat-monitor
    ];
    dconf.settings."org/gnome/shell".enabled-extensions = [
       "boatman@m-lab"
     ];
  };
}
