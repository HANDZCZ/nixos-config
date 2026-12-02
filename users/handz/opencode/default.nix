{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode = {
      enable = true;
    };
  };
}
