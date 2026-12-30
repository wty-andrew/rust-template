{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      nixpkgs,
      rust-overlay,
      flake-utils,
      ...
    }:
    flake-utils.lib.eachSystem [ "x86_64-linux" "aarch64-linux" ] (
      system:
      let
        overlays = [ (import rust-overlay) ];
        pkgs = import nixpkgs {
          inherit system overlays;
        };
        systemShell = import ./nix/shell.nix { inherit pkgs; };
        rustToolchain = pkgs.rust-bin.fromRustupToolchainFile ./rust-toolchain.toml;
        rustPlatform = pkgs.makeRustPlatform {
          cargo = rustToolchain;
          rustc = rustToolchain;
        };
      in
      {
        packages = rec {
          default = native;

          native = pkgs.callPackage ./nix/native.nix {
            inherit rustPlatform rustToolchain;
            inherit (systemShell) buildInputs;

            runtimeLibraryPath = systemShell.LD_LIBRARY_PATH;
          };

          wasm = pkgs.callPackage ./nix/wasm.nix {
            inherit rustPlatform rustToolchain;
          };
        };

        devShells.default =
          with pkgs;
          mkShell {
            inputsFrom = [ systemShell ];

            packages = [
              rustToolchain
              rust-analyzer
              vulkan-tools
            ];

            RUST_SRC_PATH = "${rustToolchain}/lib/rustlib/src/rust/library";
            inherit (systemShell) LD_LIBRARY_PATH;
          };
      }
    );
}
