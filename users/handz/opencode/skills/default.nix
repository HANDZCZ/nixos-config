{ user-info, pkgs, ... }:

let
  skills = pkgs.ai-agents.skills;
in {
  home-manager.users.${user-info.name} = {
    programs.opencode.skills = {
      inherit (skills)
        stop-slop
        handoff
        wait-what;
    };
  };
}
