{ pkgs ? import <nixpkgs> {} }:
{
    imports = [
        ./config-files/example/default.nix
    ];
}