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
            jetBrains = {
                caches = lib.mkOption {
                    type = lib.types.bool;
                    default = false;
                    description = "Whether to protect JetBrains caches from mole-cleaner.";
                };
                toolboxCaches = lib.mkOption {
                    type = lib.types.bool;
                    default = false;
                    description = "Whether to protect JetBrains Toolbox caches from mole-cleaner.";
                };
                applicationSupport = lib.mkOption {
                    type = lib.types.bool;
                    default = true;
                    description = "Whether to protect JetBrains Application Support from mole-cleaner.";
                };
            };
            userConfigs = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Whether to protect user configs from mole-cleaner.";
            };
            playwrightCaches = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Whether to protect Playwright caches from mole-cleaner.";
            };
            surgeCaches = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Whether to protect Surge caches from mole-cleaner.";
            };
            gradleCaches = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Whether to protect Gradle caches from mole-cleaner.";
            };
        };
        whitelist = lib.mkOption {
            type = lib.types.lines;
            default = ''
                # Mole Whitelist - Protected paths won't be deleted
                # Add one pattern per line to keep items safe.
                ${config.home.homeDirectory}/.gradle/daemon/*
                FINDER_METADATA
                ${config.home.homeDirectory}/Library/Caches/com.apple.finder
                ${config.home.homeDirectory}/Library/Mobile Documents*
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
            ${lib.optionalString cfg.protections.jetBrains.caches "${config.home.homeDirectory}/Library/Caches/JetBrains*"}
            ${lib.optionalString cfg.protections.jetBrains.toolboxCaches "${config.home.homeDirectory}/Library/Caches/com.jetbrains.toolbox*"}
            ${lib.optionalString cfg.protections.jetBrains.applicationSupport "${config.home.homeDirectory}/Library/Application Support/JetBrains*"}
            ${lib.optionalString cfg.protections.userConfigs "${config.home.homeDirectory}/.config/*"}
            ${lib.optionalString cfg.protections.playwrightCaches "${config.home.homeDirectory}/Library/Caches/com.microsoft.playwright*"}
            ${lib.optionalString cfg.protections.surgeCaches "${config.home.homeDirectory}/Library/Caches/com.nssurge.surge-mac*"}
            ${lib.optionalString cfg.protections.surgeCaches "${config.home.homeDirectory}/Library/Application Support/com.nssurge.surge-mac/*"}
            ${lib.optionalString cfg.protections.gradleCaches "${config.home.homeDirectory}/.gradle/caches/*"}
        '';
    };
}