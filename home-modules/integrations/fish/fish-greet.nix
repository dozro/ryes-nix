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
    };
    xdg.configFile."fish/functions/greet.fish".source = "${fishGreet}/share/fish/vendor_functions.d/greet.fish";
    home.packages = [ fishGreet ];
  };
}
