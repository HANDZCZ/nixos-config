{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.permissions = [{
      actions = [ "external_directory" ];
      allow = [
        "/nix/store/*"
        "~/.local/share/opencode/*"
      ];
    }];
  };
}
