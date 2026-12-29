{
  description = "nono's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    openlogi = {
      url = "github:AprilNEA/OpenLogi?dir=packaging";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, openlogi, ... }:
    let
      system = "x86_64-linux";
    in
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        
        modules = [
          ./configuration.nix
          openlogi.nixosModules.default

          ({ pkgs, ... }: {
            disabledModules = [
              "programs/openlogi.nix"
            ];

            programs.openlogi = {
              enable = true;
              launchAtLogin = true;
              package = openlogi.packages.${system}.openlogi.overrideAttrs (old: {
                buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.zstd ];
              });
            };
          })
        ];
      };
    };
}
