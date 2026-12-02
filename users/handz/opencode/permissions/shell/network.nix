{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.settings.permissions."shell" = {
      "dig *" = "allow";
      "nslookup *" = "allow";
    };
  };
}
