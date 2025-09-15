{
  description = "Quartus for nix";
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = {
    self,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = (import ./pinned-nixpkgs.nix) system;
    in {
      packages = pkgs.callPackage ./quartus-versions.nix {};
    });
}
