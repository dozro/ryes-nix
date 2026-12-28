{config, lib, pkgs, ...}:

let
    cfg = config.programs.git.git-lfs;
in
{
    options.programs.git.git-lfs = {
        enable = lib.mkEnableOption "git-lfs";
        package = lib.mkOption {
            type = lib.types.package;
            default = pkgs.git-lfs;
            description = "The git-lfs package to install.";
        };
    };
    config = lib.mkIf cfg.enable {
        home.packages = [ cfg.package ];
    };
}