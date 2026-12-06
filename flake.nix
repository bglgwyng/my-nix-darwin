{
  description = "My nix-darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zat.url = "github:bglgwyng/zat";
    envs.url = "github:bglgwyng/envs";
  };

  outputs =
    inputs@{
      self,
      nix-darwin,
      nixpkgs,
      home-manager,
      zat,
      envs,
    }:
    let
      configuration =
        { pkgs, ... }:
        {
          # List packages installed in system profile. To search by name, run:
          # $ nix-env -qaP | grep wget
          environment.systemPackages = with pkgs; [
            nil
            nixd
            nixpkgs-fmt
            nix-tree
            #
            nodejs_24
            node-gyp
            gcc
            clang
            pnpm
            #
            wireguard-tools
            #
            devenv
          ];

          nix = {
            enable = true;
            settings = {
              experimental-features = [
                "nix-command"
                "flakes"
              ];
              substituters = [ "https://zed.cachix.org" ];
              trusted-public-keys = [ "zed.cachix.org-1:/pHQ6dpMsAZk2DiP4WCL0p9YDNKWj2Q5FL20bNmw1cU=" ];
            };
            registry.nixpkgs.to = {
              type = "github";
              owner = "NixOS";
              repo = "nixpkgs-unstable";
              rev = nixpkgs.rev;
            };
          };

          nixpkgs.config = {
            allowBroken = true;
            allowUnfree = true;
          };

          programs.direnv = {
            enable = true;
            nix-direnv.enable = true;
          };

          security.pam.services.sudo_local.touchIdAuth = true;

          # Set Git commit hash for darwin-version.
          system.configurationRevision = self.rev or self.dirtyRev or null;

          # Used for backwards compatibility, please read the changelog before changing.
          # $ darwin-rebuild changelog
          system.stateVersion = 6;

          # The platform the configuration will be used on.
          nixpkgs.hostPlatform = "aarch64-darwin";
        };
    in
    {
      # Build darwin flake using:
      # $ darwin-rebuild build --flake .#default
      darwinConfigurations.default = nix-darwin.lib.darwinSystem {
        modules = [
          configuration

          {
            users.users.bglgwyng = {
              name = "bglgwyng";
              home = "/Users/bglgwyng";
            };
          }
          home-manager.darwinModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              sharedModules = [
                zat.homeManagerModules.default
                envs.homeManagerModules.default
              ];
              users.bglgwyng = ./modules/home.nix;
              backupFileExtension = "bak";
            };

            # Optionally, use home-manager.extraSpecialArgs to pass
            # arguments to home.nix
          }
          ./modules/monoplex-kr.nix
        ];
      };
    };
}
