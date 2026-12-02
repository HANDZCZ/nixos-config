{ user-info, ... }:

{
  imports = [
    ./skills
  ];

  home-manager.users.${user-info.name} = {
    programs.opencode = {
      enable = true;
    };
  };
}
