{
  description = "Nix-Darwin and NixOS system flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixpkgs-unstable";
    
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    mac-app-util.url = "github:hraban/mac-app-util";
    
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nix-darwin, nixpkgs, home-manager, nixvim, nix-homebrew, mac-app-util, sops-nix }@inputs: 
  let
    # Reusable user config
    username = "garrett";
  in
  {
    darwinConfigurations."Garretts-MacBook-Air" = nix-darwin.lib.darwinSystem {
      specialArgs = { inherit inputs username; };
      modules = [ 
        ./hosts/macbook-air/default.nix
        mac-app-util.darwinModules.default
        nixvim.nixDarwinModules.nixvim
        
        home-manager.darwinModules.home-manager {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs username; };
            home-manager.users.${username} = import ./home/default.nix;
        }

        nix-homebrew.darwinModules.nix-homebrew {
          nix-homebrew = {
            enable = true;
            enableRosetta = true;
            user = username;
          };
        }
      ];
    };
  };
}
