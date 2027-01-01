{ inputs, config, lib, pkgs, pkgs-unstable, host-info, ... }:

let
  user-info = {
    name = "handz";
  };

  system-arch = pkgs.stdenv.hostPlatform.system;
  hm-config = config.home-manager.users.${user-info.name};

  per-host-modules = rec {
    _shared = [
      ./bash.nix
      ./btop.nix
      ./alacritty.nix
      ./starship.nix
      ./ssh.nix
      ./git.nix
      ./lazygit.nix
      ./scripts
      ./localsend.nix
      ./nixvim
      ./ranger.nix
      ./autostart.nix
      ./fonts.nix
      ./obs.nix
      ./xterm.nix
      ./browser.nix
      ./atuin.nix
      {
        home-manager.users.${user-info.name} = {
          home.packages = with pkgs; [
            # misc
            mission-center
            yt-dlp
            sops

            # media player
            mpv

            # music
            pkgs-unstable.pear-desktop

            # for testing graphics, steam, gamescope, ...
            vulkan-tools
          ];
        };
      }
    ];

    nixos-desktop = _shared ++ [
      ../../modules/sunshine.nix
      ../../modules/piper.nix
      ../../modules/virt-manager.nix
      ./niri
      ./cursor_icon_themes.nix
      ./noctalia
      ./xdg_portals.nix
      ./zerotierone.nix
      ./nemo.nix
      ./nixcord.nix
      ./vscode.nix
      ./containerization.nix
      ./qimgv.nix
      ./distrobox.nix
      ./gaming.nix
      ./opencode
      ./opencode/providers/strata-local.nix
      {
        home-manager.users.${user-info.name} = {
          imports = [
            ../../modules/home-manager/prefer-dark.nix
            ../../modules/home-manager/polkit-gnome.nix
          ];

          home.packages = with pkgs; [
            inputs.deploy-rs.packages.${system-arch}.deploy-rs

            # Misc
            pkgs-unstable.signal-desktop
            qbittorrent
          ];
        };
      }
    ];

    nixos-laptop = _shared ++ [
      ../../modules/kde-plasma.nix
      ../../modules/cloudflare-warp.nix
      {
        home-manager.users.${user-info.name} = {
          home.packages = with pkgs; [
            moonlight-qt
          ];
        };
      }
    ];

    Behemoth = [
      ./bash.nix
      ./btop.nix
      ./starship.nix
      ./ssh.nix
      ./git.nix
      ./lazygit.nix
      ./scripts
      ./nixvim
      ./ranger.nix
      ./autostart.nix
      ./fonts.nix
      ../../modules/cloudflare-warp.nix
      ./browser.nix
      ./sofka.nix
      ./containerization.nix
      ./akcenta
      ./atuin.nix
      ./opencode
    ];

    # ------ SERVERS ------

    _shared_servers = [
      ./bash.nix
      ./btop.nix
      ./starship.nix
      ./ssh.nix
      ./lazygit.nix
      ./nixvim
      ./ranger.nix
      ./atuin.nix
    ];

    Athena = _shared_servers;
    Hephaestus = _shared_servers;

    # ------ VMS ------
    _vms = [
      ./btop.nix
    ];
  };
in {
  imports = if per-host-modules ? "${host-info.hostName}"
    then per-host-modules.${host-info.hostName}
    else if host-info ? vm-name
      then per-host-modules._vms
      else throw "User ${user-info.name}: User config for host ${host-info.hostName} not found.";
  _module.args = { inherit user-info hm-config; };

  users.users.${user-info.name} = {
    isNormalUser = true;
    initialPassword = lib.mkIf (!host-info ? vm-name) "secure_tm";
    extraGroups = [ "wheel" "networkmanager" "gamemode" "libvirtd" ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIB6xx4qalYuHJgxsa0oHWxy+KrdBQFxs8514MFa5rN54 handz@nixos-desktop"
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDG94E3IrE4AEeFateNZAsS9mSm+wmQiZlCvDojFDGVGNyvx0AKGPMAlH+aUG/3zUbjX8ZBlAncxntcH0qDlPV/aHQkZRRM5k+dpa7860Nb5rSa0ILoDoc9zl18Ptkp0qG+/KSw4R+Xu0jlHpYPa3Cgl2v+YSxYywFOMu6oZ21Iunv3KYFbiKumvwIKsUT0YhrTq8U9GyY9PBElT4aBV/AFGiwgY4KaaVTNt49R9gbtZ36yOAX9gCO+/ceEgUE7F3W4K/r2oYpbXAfcTxnCDk7NGpsThD1/mk2bQSNdu3AR6H7VYYHK4FM43Cq91nmQOeAT5Qd2UiZBwuRbE0iiruc50IgYiQh5J41CFxSEqjI5TIi1LViuQ7obMtSg7+hfkIYhfMtdpxAhk6nk3jwmCyRpkJ/P5cS0qcGUUXxM3bikW/8qk1ChDNpJWJOsS/yu6L4oLYezdrqznFut62KI57w32T9HATyEb39NGphAfvAfope17RGK4HZ5mHiEJyXzGgc= handz@DESKTOP-1OPEM0P"
    ];
    packages = with pkgs; [];
  };

  home-manager.users.${user-info.name} = {
    home.sessionVariables = {
      NIXOS_OZONE_WL = "1";
    };
    xdg.mimeApps = {
      enable = true;
    };

    home.packages = with pkgs; [
      # basic utils
      htop
      fastfetch
      eza
      bat
      file
      dua
      gnumake
      fd
      nvd
    ]
    # htop for nvidia cards
    ++ lib.optionals config.hardware.nvidia.enabled [ pkgs.nvtopPackages.nvidia ];

    # WARN: use legacy home-manager setting so gtk4 apps get themed
    #       this also silences the warning
    gtk.gtk4.theme = lib.mkDefault hm-config.gtk.theme;

    home.username = "${user-info.name}";
    home.homeDirectory = "/home/${user-info.name}";
    home.stateVersion = "25.11";
  };

  # Fix for dead .gvfs mount in home and owned by root
  # Issue: https://github.com/nix-community/home-manager/issues/10300
  systemd.services."home-manager-${user-info.name}".environment.GIO_USE_VFS = "local";
}
