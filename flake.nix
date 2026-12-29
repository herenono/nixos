{
  description = "nono's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    nixpkgs-2605.url = "github:NixOS/nixpkgs/nixos-26.05";

    openlogi = {
      url = "github:AprilNEA/OpenLogi?dir=packaging";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-2605, openlogi, ... }:
    let
      system = "x86_64-linux";

      pkgs-2605 = import nixpkgs-2605 {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;

        specialArgs = {
          inherit openlogi system pkgs-2605;
        };

        modules = [
          ./configuration.nix
          ./modules/openlogi.nix
          ./modules/code-server.nix
        ];
      };
    };
}