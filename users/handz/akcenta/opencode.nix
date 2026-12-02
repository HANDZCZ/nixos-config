{ user-info, hm-config, pkgs, ... }:

let
  skills = pkgs.ai-agents.skills;
in {
  home-manager.users.${user-info.name} = {
    programs.opencode = {
      skills = {
        inherit (skills)
          devops-security;
      };
    };
  };
}
