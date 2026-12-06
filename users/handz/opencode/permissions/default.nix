{ lib, user-info, ... }:

{
  imports = removeAttrs (builtins.readDir ./.) [ "default.nix" ]
    |> lib.mapAttrsToList (name: _: import ./${name});

  home-manager.users.${user-info.name} = {
    programs.opencode.nx.permissions.rules = [
      {
        actions = [
          "*"
          "edit"
          "shell"
          "generate_image"
          "external_directory"
        ];
        ask = [ "*" ];
        priority = 0;
      }
      {
        actions = [
          "read"
          "glob"
          "grep"
          "webfetch"
          "websearch"
          "question" ];
        allow = [ "*" ];
        priority = 10;
      }
    ];
  };
}
