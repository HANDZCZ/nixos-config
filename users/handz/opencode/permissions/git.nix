{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.nx.permissions.rules = [{
      actions = [ "shell" ];
      allow = [
        "git -C * diff *"
        "git -C * log *"
        "git -C * show *"
        "git -C * status *"
        "git diff *"
        "git log *"
        "git show *"
        "git status *"
      ];
    }];
  };
}
