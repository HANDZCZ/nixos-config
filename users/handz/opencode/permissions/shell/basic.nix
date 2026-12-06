{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.nx.permissions.rules = [{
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
