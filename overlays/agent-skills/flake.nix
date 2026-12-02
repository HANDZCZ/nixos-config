{
  description = "Agent skills flake";

  inputs = {
    stop-slop = {
      url = "github:hardikpandya/stop-slop";
      flake = false;
    };
    mattpocock-skills = {
      url = "github:mattpocock/skills";
      flake = false;
    };
    devops-security = {
      url = "github:bagelhole/DevOps-Security-Agent-Skills";
      flake = false;
    };
  };

  outputs = { mattpocock-skills, ... }@inputs: {
    skills = {
      stop-slop = inputs.stop-slop.outPath;
      handoff = "${mattpocock-skills}/skills/productivity/handoff/SKILL.md";
      wait-what = "${mattpocock-skills}/skills/productivity/wait-what/SKILL.md";
      devops-security = inputs.devops-security.outPath;
    };
  };
}
