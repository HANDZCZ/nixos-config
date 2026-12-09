{ hm-config, lib, user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      extraPackages = [];
    };
  };
}
