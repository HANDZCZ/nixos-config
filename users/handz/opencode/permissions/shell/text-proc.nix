{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.settings.permissions."shell" = {
      "cut *" = "allow";
      "sort *" = "allow";
      "wc *" = "allow";
      "echo *" = "allow";
      "printf *" = "allow";
      "sed *" = "allow";
      "awk *" = "allow";

      "jq *" = "allow";
      "yq *" = "allow";
    };
  };
}
