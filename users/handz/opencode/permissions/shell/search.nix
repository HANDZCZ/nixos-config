{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.nx.permissions.rules = [{
      actions = [ "shell" ];
      allow = [
        "find *"
        "fd"
        "fd -- *"
        "grep *"
      ];
    }];
  };
}
