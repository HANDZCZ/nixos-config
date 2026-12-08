{ pkgs, inputs, ... }:

let
  niri-nix-pkgs = inputs.niri-nix.packages.${pkgs.stdenv.hostPlatform.system};
in {
  environment.systemPackages = with pkgs; [
    (niri-nix-pkgs.xwayland-satellite-unstable.override {
      patches = [(
        pkgs.fetchpatch2 {
          name = "Fix-systemd-notification.diff";
          url = "https://github.com/Supreeeme/xwayland-satellite/commit/6f6b617966b81e097f60b0ab81a6aa7ada3dfff5.diff?full_index=1";
          hash = "sha256-qN0Jr2hYTPgfolKDdRhAxO3DNOyLuQWeML7YLcQ7mGs=";
        }
      )];
    })
    alacritty
    wev
  ];

  programs.niri.enable = true;
  services.playerctld.enable = true;
}
