{config, lib, pkgs, ...}:

let
  cfg = config.programs.zed-editor;
in
{
  options.programs.zed-editor = {
    formatOnSave = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "enable formatting on save";
    };
    autoUpdate = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Whether or not to automatically check for updates.";
    };
    closeOnFileDelete = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Whether to automatically close editor tabs when their corresponding files are deleted from disk. When enabled, this setting will automatically close tabs for files that have been deleted from the file system. This is particularly useful for workflows involving temporary or scratch files that are frequently created and deleted. When disabled (default), deleted files remain open with a strikethrough through their tab title.";
    };
    autoSignatureHelp = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Show method signatures in the editor when inside parentheses. For reference see https://github.com/zed-industries/zed/blob/a83ce67129ca2ba66addf5f5707cd2aa775f9f5b/docs/src/reference/all-settings.md#auto-signature-help";
      };
      afterEdits = lib.mkOption {
        type = lib.types.bool;
        default = cfg.autoSignatureHelp.enable;
        description = "Whether to show the signature help after completion or a bracket pair inserted. If autoSignatureHelp.enable is enabled, this setting will be treated as enabled also.";
      };
    };
    autoSave = {
      preset = lib.mkOption {
        # reference: https://github.com/zed-industries/zed/blob/a83ce67129ca2ba66addf5f5707cd2aa775f9f5b/docs/src/reference/all-settings.md#autosave
        type = lib.types.enum [
          # autosave when focus changes
          "on_focus_change"
          # disable autosave
          "off"
          # autosave when the active window changes
          "on_window_change"
          # autosave after an inactivity period
          "after_delay"
        ];
        default = "on_focus_change";
        description = "Autosave settings, for reference see https://github.com/zed-industries/zed/blob/a83ce67129ca2ba66addf5f5707cd2aa775f9f5b/docs/src/reference/all-settings.md#autosave.";
      };
      delay = lib.mkOption {
        type = lib.types.nullOr lib.types.int;
        default = null;
        description = "Autosave delay in ms; only set when preset is set to \"after_delay\", default is 500";
      };
    };
    commandPalette = {
      useCommandHistory = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether to use command history ranking for sorting in the command palette.";
      };
    };
    ai = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Whether to enable any AI features in Zed";
      };
    };
    direnv = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether to enable the direnv integration of zed";
      };
      load = lib.mkOption {
        type = lib.types.enum [
          # Use the shell hook to load direnv. This relies on direnv to activate upon entering the directory. Supports POSIX shells and fish.
          "shell_hook"
          # Use direnv export json to load direnv. This will load direnv directly without relying on the shell hook and might cause some inconsistencies. This allows direnv to work with any shell.
          "direct"
          # No shell environment will be loaded automatically; direnv must be invoked manually (e.g. with direnv exec) to be used.
          "disabled"
        ];
        default = if !cfg.direnv.enable then "disabled" else "direct";
        description = " Settings for direnv integration. Requires direnv to be installed. direnv integration makes it possible to use the environment variables set by a direnv configuration to detect some language servers in $PATH instead of installing them. It also allows for those environment variables to be used in tasks.";
      };
    };
  };
  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion = cfg.autoSave.delay == null || cfg.autoSave.preset == "after_delay";
        message = "only set the autosave delay when autosave is set to \"after_delay\"";
      }
      {
        assertion = cfg.direnv.load != "disabled" || !cfg.direnv.enable;
        message = "only set disabled when you don't enable it";
      }
    ];
    programs.zed-editor.userSettings = lib.mkMerge [
      (lib.mkIf cfg.formatOnSave {
        formatOnSave = "on";
      })
      (lib.mkIf (!cfg.formatOnSave) {
        formatOnSave = "off";
      })
      (lib.mkIf (cfg.autoSave.preset == "after_delay") {
        autosave = {
          after_delay = {
            milliseconds = if cfg.autoSave.delay != null then cfg.autoSave.delay else 500;
          };
        };
      })
      (lib.mkIf (cfg.autoSave.preset != "after_delay") {
        autosave = cfg.autoSave.preset;
      })
      ({auto_update = cfg.autoUpdate;})
      ({
        auto_signature_help = cfg.autoSignatureHelp.enable;
        show_signature_help_after_edits = cfg.autoSignatureHelp.afterEdits;
      })
      ({close_on_file_delete = cfg.closeOnFileDelete;})
      ({
        command_palette = {
          use_command_history = cfg.commandPalette.useCommandHistory;
        };
      })
      ({
        # we reversed the logic for that setting
        disable_ai = !cfg.ai.enable;
      })
      ({
        load_direnv = cfg.direnv.load;
      })
    ];
  };
}
