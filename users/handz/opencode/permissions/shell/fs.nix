{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.nx.permissions.rules = [{
      actions = [ "shell" ];
      allow = [
        # Read
        "cat *"
        "nl *"
        "less *"
        "head *"
        "tail *"

        # Compare
        "diff *"
        "cmp *"
        "comm *"

        # Info
        "file *"
        "ls *"
        "readlink *"
        "pwd"
        "stat *"
        "basename *"
        "dirname *"
        "realpath *"
        "du *"
        "df *"
      ];
    }];
  };
}
