{ pkgs, ... }:

{
  services.ratbagd.enable = true;
  
  hm.home.packages = with pkgs; [
    nur.repos.gepbird.mint-mod-manager
    piper
    prismlauncher
  ];
}
