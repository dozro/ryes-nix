{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.home.shell.integrations.fishGreet;
  fishGreet = pkgs.callPackage ../../../pkgs/integrations/fish/fish-greet.nix { };
in
{
  options.home.shell.integrations.fishGreet.enable =
    lib.mkEnableOption "the greet fish function";

  config = lib.mkIf cfg.enable {
    programs.fish= {
        enable = true;
        shellInit = ''
            set -l hm_vendor_funcs "${config.home.profileDirectory}/share/fish/vendor_functions.d"
            if test -d "$hm_vendor_funcs"; and not contains -- "$hm_vendor_funcs" $fish_function_path
            set -p fish_function_path "$hm_vendor_funcs"
            end
      '';
    };
    home.packages = [ fishGreet ];
  };
}
