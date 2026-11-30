{ pkgs ? import <nixpkgs> {} }:
{
    ryeConfigFiles = import ./config-files/default.nix { inherit pkgs; };
}