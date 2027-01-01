{
  description = "NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    multiverse.url = "github:fzakaria/nixpkgs-multiverse";

    flake-compat.url = "github:NixOS/flake-compat";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-plugins = {
      url = "github:noctalia-dev/official-plugins";
      flake = false;
    };

    noctalia-plugins-community = {
      url = "github:noctalia-dev/community-plugins";
      flake = false;
    };

    nixcord = {
      url = "github:4evy/nixcord";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        nixpkgs-packages.follows = "nixpkgs";
        nixpkgs-ci.follows = "nixpkgs";
        home-manager.follows = "home-manager";
        nix-darwin.follows = "";
        treefmt-nix.follows = "";
      };
    };

    nix-cachyos-kernel = {
      url = "github:xddxdd/nix-cachyos-kernel/release";
      inputs = {
        flake-compat.follows = "flake-compat";
        flake-parts.follows = "flake-parts";
      };
    };

    nix-gaming = {
      url = "github:fufexan/nix-gaming";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
        flake-compat.follows = "flake-compat";
      };
    };

    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.11";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
      };
    };

    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri-nix = {
      url = "git+https://codeberg.org/BANanaD3V/niri-nix";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };

    nix-tools-steam = {
      url = "github:HANDZCZ/nix-tools-steam";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
      };
    };

    deploy-rs = {
      url = "github:serokell/deploy-rs";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-compat.follows = "";
      };
    };

    microvm = {
      url = "github:HANDZCZ/microvm.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-compat.follows = "";
      };
    };

    sofka = {
      url = "github:nklmilojevic/sofka";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    nix-opencode = {
      url = "github:HANDZCZ/nix-opencode";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
        flake-parts.follows = "flake-parts";
      };
    };

    jailed-agents = {
      url = "github:andersonjoseph/jailed-agents";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        llm-agents.inputs.nixpkgs.follows = "nixpkgs";
        llm-agents.inputs.flake-parts.follows = "flake-parts";
      };
    };
  };

  nixConfig = {
    extra-substituters = [
      "https://nix-community.cachix.org"
      "https://cache.lantian.pub/lantian" # nix-cachyos-kernel
      "https://nix-gaming.cachix.org"
      "https://nkl-sofka.cachix.org"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=" # nix-cachyos-kernel
      "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
      "nkl-sofka.cachix.org-1:hLg9frFNJynrxe7SSBb/p6pbawlpZmG10bw+wLsTufw="
    ];
  };

  outputs = { self, deploy-rs, ... }@inputs: {
    nixosConfigurations = let
      inherit (import ./hosts {
        flake = self;
        inherit inputs;
      }) mkHostConfig;
    in {
      nixos-desktop = mkHostConfig { folder = "desktop"; };
      nixos-laptop = mkHostConfig { folder = "laptop"; };
      Behemoth = mkHostConfig {
        folder = "Behemoth";
        host-info.hostName = "Behemoth";
      };

      # ------ SERVERS ------
      Athena = mkHostConfig {
        folder = "Athena";
        host-info.hostName = "Athena";
      };

      Hephaestus = mkHostConfig {
        folder = "Hephaestus";
        host-info.hostName = "Hephaestus";
      };
    };

    deploy.nodes = let
      activateNixos = name: let
        nixos-config = self.nixosConfigurations.${name};
        arch = nixos-config.config.nixpkgs.pkgs.stdenv.hostPlatform.system;
      in deploy-rs.lib.${arch}.activate.nixos nixos-config;
    in {
      Athena = {
        hostname = "10.10.0.25";
        profiles.system = {
          user = "root";
          sshUser = "handz";
          interactiveSudo = true;
          path = activateNixos "Athena";
        };
      };
      Hephaestus = {
        hostname = "192.168.0.20";
        profiles.system = {
          user = "root";
          sshUser = "handz";
          interactiveSudo = true;
          fastConnection = true;
          path = activateNixos "Hephaestus";
        };
      };
    };

    checks = builtins.mapAttrs (system: deployLib: deployLib.deployChecks self.deploy) deploy-rs.lib;
  };
}
