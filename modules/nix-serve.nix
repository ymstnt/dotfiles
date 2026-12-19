{ config, pkgs, ... }:

{
  services.nix-serve = {
    enable = true;
    package = pkgs.nix-serve-ng;
    secretKeyFile = config.secrets.nix-cache-signing-key;
    openFirewall = true;
  };
 }
