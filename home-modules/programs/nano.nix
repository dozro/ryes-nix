{config, lib, pkgs, ...}:

let
    cfg = config.programs.nano;
in
{
    options.programs.nano = {
        enable = lib.mkEnableOption "nano";
        package = lib.mkOption {
            type = lib.types.package;
            default = pkgs.nano;
            description = "The nano package to install.";
        };
        rc = lib.mkOption {
            type = lib.types.lines;
            default = "";
            description = "The system-wide nano configuration. See nanorc(5).";
        };
    };
    config = lib.mkIf cfg.enable {
        home.packages = [ cfg.package ];
        xdg.configFile."nano/nanorc".text = ''
            ${cfg.rc}
        '';
    };
}