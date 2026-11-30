{ pkgs ? import <nixpkgs> {} }:
{
    rye-config-files-example = pkgs.writeText "example.txt" ''
        # Managed from custom channel
        enabled = true
    '';
}