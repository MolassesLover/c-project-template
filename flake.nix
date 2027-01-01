{
  description = "MolassesLover's C project template";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = (import nixpkgs { inherit system; });
          boehmgc = pkgs.callPackage misc/nix/deps/boehmgc-cmake.nix { };
          program = pkgs.callPackage misc/nix/package.nix { inherit boehmgc; };
        in
        {
          inherit program;
          default = program;
          devShell = pkgs.mkShell { inputsFrom = [ program ]; };
        }
      );
    };
}
