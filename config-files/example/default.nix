{ pkgs ? import <nixpkgs> {} }:
{
    pkgs.writeText "example.txt" ''
        # Managed from custom channel
        enabled = true
    '';
}