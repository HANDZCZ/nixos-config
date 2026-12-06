{ user-info, pkgs, lib, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.nx = {
      addons = {
        stop-slop.enable = true;
        ponytail.enable = true;
        caveman = {
          enable = true;
          package = pkgs.nix-opencode.caveman.overrideAttrs (prev: lib.recursiveUpdate prev {
            passthru.exports._disabled = [ "instructions" ];
          });
        };
      };
      bundles = {
        mattpocock-skills = {
          enable = true;
          skills.include = [
            ".+/(handoff|wait-what)"
          ];
        };
      };
    };
  };
}
