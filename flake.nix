{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    self.submodules = true;

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    minimal-tmux = {
      url = "github:niksingh710/minimal-tmux-status";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nur,
      minimal-tmux,
      stylix,
      zen-browser,
      ...
    }@inputs:
    {
      nixosConfigurations = {
        tpt14-g3 =
          let
            specialArgs = { inherit inputs; };
          in
          nixpkgs.lib.nixosSystem {
            inherit specialArgs;
            modules = [
              nur.modules.nixos.default
              stylix.nixosModules.stylix
              ./configuration.nix
              ./tpt14-g3

              home-manager.nixosModules.home-manager
              {
                home-manager.useGlobalPkgs = true;
                home-manager.useUserPackages = true;

                home-manager.extraSpecialArgs = inputs // specialArgs;
                home-manager.users.ha = import ./tpt14-g3/home.nix;
              }
            ];
          };

        tpt14-g5 =
          let
            specialArgs = { inherit inputs; };
          in
          nixpkgs.lib.nixosSystem {
            inherit specialArgs;
            modules = [
              nur.modules.nixos.default
              stylix.nixosModules.stylix
              ./configuration.nix
              ./tpt14-g5

              home-manager.nixosModules.home-manager
              {
                home-manager.useGlobalPkgs = true;
                home-manager.useUserPackages = true;

                home-manager.extraSpecialArgs = inputs // specialArgs;
                home-manager.users.ha = import ./tpt14-g5/home.nix;
              }
            ];
          };

        seffradev =
          let
            specialArgs = { inherit inputs; };
          in
          nixpkgs.lib.nixosSystem {
            inherit specialArgs;
            modules = [
              nur.modules.nixos.default
              stylix.nixosModules.stylix
              ./configuration.nix
              ./seffradev

              home-manager.nixosModules.home-manager
              {
                home-manager.useGlobalPkgs = true;
                home-manager.useUserPackages = true;

                home-manager.extraSpecialArgs = inputs // specialArgs;
                home-manager.users.ha = import ./seffradev/home.nix;
              }
            ];
          };

        omen =
          let
            specialArgs = { inherit inputs; };
          in
          nixpkgs.lib.nixosSystem {
            inherit specialArgs;
            modules = [
              nur.modules.nixos.default
              stylix.nixosModules.stylix
              ./configuration.nix
              ./omen

              home-manager.nixosModules.home-manager
              {
                home-manager.useGlobalPkgs = true;
                home-manager.useUserPackages = true;

                home-manager.extraSpecialArgs = inputs // specialArgs;
                home-manager.users.ha = import ./omen/home.nix;
              }
            ];
          };
      };
    };
}
