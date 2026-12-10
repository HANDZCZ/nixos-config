{ user-info, pkgs, ... }:

{
  imports = [
    ./theming.nix
    ./config.nix
  ];

  home-manager.users.${user-info.name} = {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      package = pkgs.noctalia;
      extraPackages = [];
    };
  };
}
