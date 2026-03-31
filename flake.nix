{
  description = "openFrameworks 0.12.1 packaging for Nix/NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    openframeworks-src = {
      url = "github:openframeworks/openFrameworks/0.12.1";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, flake-utils, openframeworks-src }:
    let
      perSystem = flake-utils.lib.eachDefaultSystem (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          openframeworksPkg = pkgs.callPackage ./pkgs/default.nix {
            src = openframeworks-src;
          };
        in {
          packages = {
            default = openframeworksPkg;
            openframeworks = openframeworksPkg;
          };

          devShells.default = pkgs.mkShell {
            buildInputs = [
              openframeworksPkg
              pkgs.gnumake
              pkgs.cmake
              pkgs.pkg-config
              pkgs.clang
              pkgs.llvmPackages.clang-unwrapped
            ];
          };
        });
    in
    perSystem // {
      overlays.default = final: prev: {
        openframeworks = self.packages.${prev.system}.default;
      };
    };
}
