{ config, lib, ... }:

let
  cfg = config.programs.opencode;
  defaultPriorities = {
    "ask" = 1000;
    "allow" = 2000;
    "deny" = 3000;
  };

  expandResources = { action, resources, effect, priority }:
    resources |> lib.map (resource: { inherit action resource effect priority; });

  expandActions = { actions, resources, effect, priority }:
    actions |> lib.map (action: expandResources { inherit action resources effect priority; });

  expandPermission = { actions, priority, ... }@args: let
    mkExpand = effect:
      expandActions {
        inherit actions effect;
        resources = args.${effect};
        priority = if priority != null then priority
          else defaultPriorities.${effect};
      };
    in [
      (mkExpand "allow")
      (mkExpand "ask")
      (mkExpand "deny")
    ];

  permissions = cfg.permissions
    |> lib.map expandPermission
    |> lib.flatten
    |> lib.sortOn (p: p.priority);
in {
  options.programs.opencode.permissions = lib.mkOption {
    type = lib.types.listOf (lib.types.submodule {
      options = {
        actions = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [];
          description = "Actions this rule applies to.";
        };
        allow = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [];
          description = "Patterns that are allowed without prompting.";
        };
        ask = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [];
          description = "Patterns that require user confirmation.";
        };
        deny = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [];
          description = "Patterns that are always blocked.";
        };
        priority = lib.mkOption {
          type = lib.types.nullOr lib.types.int;
          description = ''
            Higher values = higher prioritized.

            When null (the default) is used, default priorities are set based on the effect.
          '';
        };
      };
    });
    default = [];
    description = "Permission rules for opencode.";
  };

  config = lib.mkIf cfg.enable {
    programs.opencode.settings.permissions = lib.mkForce permissions;
  };
}
