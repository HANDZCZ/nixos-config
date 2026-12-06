{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.nx.permissions.rules = [{
      actions = [ "shell" ];
      ask = [
        "*>*"
        "*sed *"
        "*awk *"
        "*tee *"
        "*find *-exec*"
        "*find *-delete*"
      ];
      priority = 5000;
    }];
  };
}
