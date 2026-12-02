{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.settings.permissions."shell" = {
      "free *" = "allow";
      "uname *" = "allow";
      "whoami" = "allow";
      "id *" = "allow";
      "uptime" = "allow";
      "ps *" = "allow";
      "pgrep *" = "allow";
      "hostname" = "allow";
    };
  };
}
