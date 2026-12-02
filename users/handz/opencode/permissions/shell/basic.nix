{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.settings.permissions."shell" = {
      "man *" = "allow";
      "type *" = "allow";
      "test *" = "allow";
      "which *" = "allow";
      "command -v *" = "allow";
      "date *" = "allow";
    };
  };
}
