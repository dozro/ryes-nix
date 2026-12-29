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
            autoIndent = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Automatically indent a newly created line to the same number of tabs and/or spaces as the previous line (or as the next line if that previous line starts a paragraph — when breaklonglines is active).";
            };
            breakLongLines = lib.mkOption {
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
            saveOnExit = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Save a changed buffer automatically on exit (^X); don’t prompt.";
            };
            noNewLines = lib.mkOption {
                type = lib.types.bool;
                default = false;
                description = "Don’t automatically add a newline when a text does not end with one. (This can cause you to save non-POSIX text files.)";
            };
            useModernBindings = lib.mkOption {
                type = lib.types.bool;
                default = false;
                description = "Use key bindings similar to the ones that most modern programs use: ^X cuts, ^C copies, ^V pastes, ^Z undoes, ^Y redoes, ^F searches forward, ^G searches next, ^S saves, ^O opens a file, ^Q quits, and (when the terminal permits) ^H shows help. Furthermore, ^A sets the mark, ^B searches backward, ^D searches previous, ^R makes replacements, ^P shows the position, ^T goes to a line, ^W writes out a file, and ^E executes a command. When used, this option must be put near the beginning of your nanorc file, before any bind command. (Note that this overrides option preserve.)";
            };
            enableHistoryLog = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Save the last hundred search strings and replacement strings and executed commands, so they can be easily reused in later sessions.";
            };
        };
        syntaxHighlighting = {
            nanorc = {
                # not yet used
                enable = lib.mkOption {
                    type = lib.types.bool;
                    default = true;
                    description = "enable the nanorc syntax highlighting";
                };
                package = lib.mkOption {
                    type = lib.types.package;
                    default = pkgs.nanorc;
                    description = "The nanorc (for syntax highlighting) package to install.";
                };
            };
        };
    };
    config = lib.mkIf cfg.enable {
        home.packages = 
            [ cfg.package ]
            ++ lib.optionals cfg.syntaxHighlighting.nanorc.enable [
                cfg.syntaxHighlighting.nanorc.package
            ];
        xdg.configFile."nano/nanorc".text = ''
            ${cfg.rc}
            ${lib.optionalString cfg.options.backup.enable "set backup"}
            ${lib.optionalString (cfg.options.backup.enable && cfg.options.backup.dir != null) "set backupdir ${cfg.options.backup.dir}"}
            ${lib.optionalString cfg.options.autoIndent "set autoindent"}
            ${lib.optionalString cfg.options.breakLongLines "set breaklonglines"}
            ${lib.optionalString cfg.options.fileLocking "set locking"}
            ${lib.optionalString cfg.options.linenumbers "set linenumbers"}
            ${lib.optionalString cfg.options.saveOnExit "set saveonexit"}
            ${lib.optionalString cfg.options.noNewLines "set nonewlines"}
            ${lib.optionalString cfg.options.useModernBindings "set modernbindings"}
            ${lib.optionalString cfg.options.enableHistoryLog "set historylog"}
        '';
    };
}