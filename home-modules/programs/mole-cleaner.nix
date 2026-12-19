{config, lib, pkgs, ...}:

let
    cfg = config.programs.mole-cleaner;
in
{
    options.programs.mole-cleaner = {
        enable = lib.mkEnableOption "mole-cleaner";
        package = lib.mkOption {
            type = lib.types.package;
            default = pkgs.mole-cleaner;
            description = "The mole-cleaner package to install.";
        };
        protectDownloadsFolder = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Whether to protect the Downloads folder from mole-cleaner.";
        };
        protectDocumentsFolder = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Whether to protect the Documents folder from mole-cleaner.";
        };
        protections = {
            jetBrainsCaches = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Whether to protect JetBrains caches from mole-cleaner.";
            };
            userConfigs = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Whether to protect user configs from mole-cleaner.";
            };
        };
        whitelist = lib.mkOption {
            type = lib.types.lines;
            default = ''
                # Mole Whitelist - Protected paths won't be deleted
                # Add one pattern per line to keep items safe.
                ~/.gradle/daemon/*
                ~/Library/Caches/ms-playwright*
                ~/Library/Caches/com.nssurge.surge-mac/*
                ~/Library/Application Support/com.nssurge.surge-mac/*
                FINDER_METADATA
                ~/.gradle/caches/*
                ~/Library/Caches/JetBrains*
                ~/Library/Caches/com.jetbrains.toolbox*
                ~/Library/Application Support/JetBrains*
                ~/Library/Caches/com.apple.finder
                ~/Library/Mobile Documents*
            '';
            description = "Which files to protect from mole-cleaner. Each line is a glob pattern.";
        };
    };

    config = lib.mkIf cfg.enable {
        home.packages = [ cfg.package ];
        xdg.configFile."mole/whitelist".text = ''
            ${cfg.whitelist}
            ${lib.optionalString cfg.protectDownloadsFolder "${config.home.homeDirectory}/Downloads/*"}
            ${lib.optionalString cfg.protectDocumentsFolder "${config.home.homeDirectory}/Documents/*"}
            ${lib.optionalString cfg.protections.jetBrainsCaches "${config.home.homeDirectory}/Library/Caches/JetBrains*"}
            ${lib.optionalString cfg.protections.userConfigs "${config.home.homeDirectory}/.config/*"}
        '';
    };
}