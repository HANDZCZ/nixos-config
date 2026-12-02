{ user-info, ... }:

{
  imports = [
    ./skills
    ./permissions
  ];

  home-manager.users.${user-info.name} = {
    imports = [
      ../../../modules/home-manager/opencode.nix
    ];

    programs.opencode = {
      enable = true;
    };
  };
}
