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
        options = {
            backup = {
                enable = lib.mkOption {
                    type = lib.types.bool;
                    default = false;
                    description = "enable the backup option";
                };
                dir = lib.mkOption {
                    type = lib.types.path;
                    default = "${config.home.homeDirectory}/.local/nano/backup";
                    description = "The directory the backup should be made to";
                };
            };
            autoindent = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Automatically indent a newly created line to the same number of tabs and/or spaces as the previous line (or as the next line if that previous line starts a paragraph — when breaklonglines is active).";
            };
            breaklonglines = lib.mkOption {
                type = lib.types.bool;
                default = false;
                description = "Automatically hard-wrap the current line when it becomes overlong — that is: when it becomes wider than the value given with set fill (which defaults to the width of the terminal minus eight).";
            };
            fileLocking = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Use vim-style lock-files when editing files.";
            };
            linenumbers = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Display line numbers to the left of the text area. (Any line with an anchor additionally gets a mark in the margin.)";
            };
        };
    };
    config = lib.mkIf cfg.enable {
        home.packages = [ cfg.package ];
        xdg.configFile."nano/nanorc".text = ''
            ${cfg.rc}
            ${lib.optionalString cfg.options.backup.enable "set backup"}
            ${lib.optionalString (cfg.options.backup.enable && cfg.options.backup.dir != null) "set backupdir ${cfg.options.backup.dir}"}
            ${lib.optionalString cfg.options.autoindent "set autoindent"}
            ${lib.optionalString cfg.options.breaklonglines "set breaklonglines"}
            ${lib.optionalString cfg.options.fileLocking "set locking"}
            ${lib.optionalString cfg.options.linenumbers "set linenumbers"}
        '';
    };
}