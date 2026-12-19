{ config, pkgs, nix-index-database, ... }:

{
  imports = [
    nix-index-database.nixosModules.nix-index
  ];

  nixpkgs.config.allowUnfree = true;

  nix = {
    package = pkgs.lixPackageSets.stable.lix;
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      max-jobs = 1;
      trusted-users = [ "ymstnt" ];
      substituters = [
        "https://nix-cache.tchfoo.com"
        "https://cosmic.cachix.org/"
        "https://nix-community.cachix.org"
      ];
      trusted-public-keys = [
        "cosmic.cachix.org-1:Dya9IyXD4xdBehWjrkPv6rtxpmMdRel02smYzA85dPE="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "gepbird-nur-packages.cachix.org-1:Ip2iveknanFBbJ2DFWk8cDomfRquUJiMWS/2fSeuMis="
        "nix-cache.tchfoo.com-1:pWK4l0phRA3bE0CviZodEQ5mWAQYoiuVi2LML+VNtNY="
      ];
      initial-connect-timeout = 30;
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
    optimise = {
      automatic = true;
      dates = [ "02:00 "];
    };
  };

  programs.nh = {
    enable = true;
    flake = "${config.hm.home.homeDirectory}/dotfiles";
  };

  programs.nix-index-database.comma.enable = true;

  hm.home.packages = with pkgs; [
    cachix
    dix
    hydra-check
    nix-inspect
    nix-output-monitor
    nixpkgs-review
    nix-update
  ];
}
