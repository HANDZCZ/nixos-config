{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.settings.permissions = {
      "shell" = {
        "git -C * diff *" = "allow";
        "git -C * log *" = "allow";
        "git -C * show *" = "allow";
        "git -C * status *" = "allow";
        "git diff *" = "allow";
        "git log *" = "allow";
        "git show *" = "allow";
        "git status *" = "allow";
      };
    };
  };
}
