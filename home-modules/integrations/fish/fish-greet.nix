{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.shell.integrations.fishGreet;
in
{
  options.shell.integrations.fishGreet.enable =
    lib.mkEnableOption "the greet fish function";

  config = lib.mkIf cfg.enable {
    programs.fish.enable = true;
    home.packages = [ (pkgs.callPackage ../../pkgs/integrations/fish/fish-greet.nix { }) ];
  };
}
