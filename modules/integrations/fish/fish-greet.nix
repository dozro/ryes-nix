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
    programs.fish.shellInit = ''
        set -l hm_vendor_funcs "${config.home.profileDirectory}/share/fish/vendor_functions.d"
        if test -d "$hm_vendor_funcs"; and not contains -- "$hm_vendor_funcs" $fish_function_path
        set -p fish_function_path "$hm_vendor_funcs"
        end
      '';
    environment.systemPackages = [ (pkgs.callPackage ../../../pkgs/integrations/fish/fish-greet.nix { }) ];
  };
}