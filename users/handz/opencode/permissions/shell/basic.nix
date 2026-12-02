{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.permissions = [{
      actions = [ "shell" ];
      allow = [
        "man *"
        "type *"
        "test *"
        "which *"
        "command -v *"
        "date *"
      ];
    }];
  };
}
