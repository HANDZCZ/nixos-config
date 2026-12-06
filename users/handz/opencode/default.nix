{ user-info, ... }:

{
  imports = [
    ./skills
    ./permissions
  ];

  home-manager.users.${user-info.name} = {
    programs.opencode = {
      enable = true;
      nx.permissions.enable = true;
    };
  };
}
