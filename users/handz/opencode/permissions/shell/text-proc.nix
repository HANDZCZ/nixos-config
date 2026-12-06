{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.nx.permissions.rules = [{
      actions = [ "shell" ];
      allow = [
        "cut *"
        "sort *"
        "wc *"
        "echo *"
        "printf *"

        "jq *"
        "yq *"
      ];
    }];
  };
}
