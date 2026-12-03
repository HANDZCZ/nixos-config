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
        "*find *-ok*"
        "*find *-exec*"
        "*find *-execdir*"
        "*find *-delete*"
        "*git commit*"
        "*git push*"
      ];
      priority = 5000;
    }];
  };
}
