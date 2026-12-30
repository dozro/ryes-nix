{config, lib, pkgs, ...}:

let
    cfg = config.programs.clamav;
in
{
  options.programs.clamav = {
    enable = lib.mkEnableOption "clamav";
    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.clamav;
      description = "The clamav package to install.";
    };
  };
  config = lib.mkIf cfg.enable {
    home.packages = [ cfg.package ];
  };
}
