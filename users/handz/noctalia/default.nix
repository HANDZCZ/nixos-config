{ user-info, pkgs, ... }:

{
  imports = [
    ./theming.nix
    ./config.nix
  ];

  home-manager.users.${user-info.name} = {
    imports = [
      ../../../modules/home-manager/noctalia/wallpaper.nix
    ];

    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      package = pkgs.noctalia;
      dailyWallpaper.enable = true;
      extraPackages = [];
    };
  };
}
