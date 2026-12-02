{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.settings.permissions."shell" = {
      # Read
      "cat *" = "allow";
      "nl *" = "allow";
      "less *" = "allow";
      "head *" = "allow";
      "tail *" = "allow";

      # Compare
      "diff *" = "allow";
      "cmp *" = "allow";
      "comm *" = "allow";

      # Info
      "file *" = "allow";
      "ls *" = "allow";
      "readlink *" = "allow";
      "pwd" = "allow";
      "stat *" = "allow";
      "basename *" = "allow";
      "dirname *" = "allow";
      "realpath *" = "allow";
      "du *" = "allow";
      "df *" = "allow";
    };
  };
}
