{ lib, user-info, ... }:

{
  imports = removeAttrs (builtins.readDir ./.) [ "default.nix" ]
    |> lib.mapAttrsToList (name: _: import ./${name});

  home-manager.users.${user-info.name} = {
    programs.opencode.settings.permissions = {
      "*" = "ask";
      "glob"."*" = "allow";
      "grep"."*" = "allow";
      "webfetch"."*" = "allow";
      "websearch"."*" = "allow";
      "generate_image" = "ask";
    };
  };
}
