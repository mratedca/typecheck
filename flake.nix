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
        # A C++ compiler to try things with outside Bazel: `clang++ -std=c++20 x.cpp`. The same
        # LLVM major and libc++ as the Bazel toolchain, which does not use this one. Linux only:
        # a Mac uses Xcode's.
        ++ lib.optionals stdenv.hostPlatform.isLinux [ llvmPackages_22.libcxxClang ];
      };
    });
}
