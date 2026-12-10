{ hm-config, lib, user-info, pkgs, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      package = pkgs.noctalia;
      extraPackages = [];
    };

    gtk =
      let
        settingsVersions = [ "3" "4" ];
        gtkConfigFn = version: {
          extraCss = ''
            @import url("${hm-config.xdg.configHome}/gtk-${version}.0/noctalia.css");
          '';
        };
      in {
        enable = true;
        theme = {
          name = "adw-gtk3-dark";
          package = pkgs.adw-gtk3;
        };
      } // lib.genAttrs' settingsVersions (version: lib.nameValuePair "gtk${version}" (gtkConfigFn version));

    qt =
      let
        settingsVersions = [ "5" "6" ];
        qtConfigFn = version: {
          Appearance = {
            color_scheme_path = "${hm-config.xdg.configHome}/qt${version}ct/colors/noctalia.conf";
            custom_palette = true;
          };
        };
      in {
        enable = true;
        platformTheme.name = "qtct";
        style.name = lib.mkForce null;
      } // lib.genAttrs' settingsVersions (version: lib.nameValuePair ("qt" + version + "ctSettings") (qtConfigFn version));

    programs.alacritty.settings =
      let
        alacritty = hm-config.programs.alacritty;
      in {
        general.import = lib.mkIf (alacritty.enable && alacritty.settings != {}) [ "themes/noctalia.toml" ];
      };
  };
}
