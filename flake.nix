{
  description = "ymstnt's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-master.url = "github:NixOS/nixpkgs/master";
    nixpkgs-develop.url = "github:ymstnt/nixpkgs/master";
    nixpkgs-patcher.url = "github:gepbird/nixpkgs-patcher";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "";
    };
    blip = {
      url = "github:blip-net/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs-patch-lumo-desktop = {
      url = "https://github.com/NixOS/nixpkgs/pull/589916.diff";
      flake = false;
    };
    nixpkgs-patch-lumo-code = {
      url = "https://github.com/NixOS/nixpkgs/pull/600453.diff";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-patcher,
      home-manager,
      sops-nix,
      ...
    }@inputs:
    {
      nixosConfigurations =
        let
          #inherit (self) outputs;
          mkSystem =
            host:
            nixpkgs-patcher.lib.nixosSystem {
              modules = [
                ./overlays
                home-manager.nixosModules.default
                sops-nix.nixosModules.sops
                host
              ];
              specialArgs = inputs;
            };
        in
        {
          andromeda = mkSystem ./hosts/andromeda;
          cassiopeia = mkSystem ./hosts/cassiopeia;
          lacerta = mkSystem ./hosts/lacerta;
        };
      nixosModules = import ./modules;
    };
}
