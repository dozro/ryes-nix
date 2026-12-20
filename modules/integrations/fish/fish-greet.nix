{ pkg }:
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.fishGreet;
in
{
  options.shell.integrations.fishGreet.enable = lib.mkEnableOption "the greet fish function";

  config = lib.mkIf cfg.enable {
    programs.fish.enable = true;
    environment.systemPackages = [ (pkgs.callPackage pkg { }) ];
  };
}