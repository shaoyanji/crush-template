{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
    nur,
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [nur.overlay.default];
        };
      in {
        devShells.default = pkgs.mkShell {
          packages = [pkgs.nur.repos.charmbracelet.crush];
          shellHook = ''
            export $(sops -d $HOME/nixconfig/modules/secrets/fullsecrets.yaml | yq -o=shell | grep GROQ)
          '';
        };
      }
    );
}
