{ pkgs ? import <nixpkgs> {} }:
let
  fenix = import (fetchTarball "https://github.com/nix-community/fenix/archive/main.tar.gz") { };
  toolchain = fenix.combine (with fenix.latest; [
    rustc
    cargo
  ]);
  rustPlatform = pkgs.makeRustPlatform {
    rustc = toolchain;
    cargo = toolchain;
  };
in{
  knotless-client = pkgs.callPackage ./knotless-client.nix { inherit rustPlatform; };
}