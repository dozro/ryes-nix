{ pkgs ? import <nixpkgs> {} }:
pkgs.writeText "example.txt" ''
  # Managed from custom channel
  # meow meow meow
  enabled = true
''