{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode = {
      nx = {
        bundles = {
          devops-security-skills.enable = true;
        };
      };
    };
  };
}
