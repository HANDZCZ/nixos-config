{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.permissions = [{
      actions = [ "shell" ];
      allow = [
        "cut *"
        "sort *"
        "wc *"
        "echo *"
        "printf *"
        "sed *"
        "awk *"

        "jq *"
        "yq *"
      ];
    }];
  };
}
