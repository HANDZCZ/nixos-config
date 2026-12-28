{ user-info, pkgs, lib, ... }:

{
  imports = [
    ./permissions
  ];

  home-manager.users.${user-info.name} = {
    programs.opencode = {
      enable = true;
      extraPackages = with pkgs; [
        python3
        jq
        yq
      ];

      nx = {
        permissions.enable = true;

        addons = {
          stop-slop.enable = true;
          ponytail.enable = true;
          caveman = {
            enable = true;
            package = pkgs.nix-opencode.caveman.overrideAttrs (prev: lib.recursiveUpdate prev {
              passthru.exports._disabled = [ "instructions" ];
            });
          };
          opencode-litellm.enable = true;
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
  };
}
