{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.permissions = [{
      actions = [ "shell" ];
      allow = [
        "free *"
        "uname *"
        "whoami"
        "id *"
        "uptime"
        "ps *"
        "pgrep *"
        "hostname"
      ];
    }];
  };
}
