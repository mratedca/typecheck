{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
      };
    in
    {
      devShells.default = pkgs.mkShell {
        packages = with pkgs; [
          bazelisk
          git
          clang-tools
        ]
        # For experiments; Bazel does not use it.
        ++ lib.optionals stdenv.hostPlatform.isLinux [ llvmPackages_22.libcxxClang ];
      };
    });
}
