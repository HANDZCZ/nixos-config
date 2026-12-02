{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.settings.permissions."shell" = {
      "find *" = "allow";
      "fd" = "allow";
      "fd -- *" = "allow";
      "grep *" = "allow";
    };
  };
}
