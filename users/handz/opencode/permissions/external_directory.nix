{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.settings.permissions = {
      "external_directory" = {
        "*" = "ask";
        "/nix/store/*" = "allow";
        "~/.local/share/opencode/*" = "allow";
      };
    };
  };
}
