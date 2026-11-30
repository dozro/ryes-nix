{ pkgs ? import <nixpkgs> {} }:
{
    exampleConfigFile = import ./example/default.nix { inherit pkgs; };
}