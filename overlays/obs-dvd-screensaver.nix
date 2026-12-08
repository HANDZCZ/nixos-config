inputs: final: prev: let
  obs-dvd-screensaver = prev.obs-studio-plugins.obs-dvd-screensaver.overrideAttrs (prevAttrs: {
    patches = (prevAttrs.patches or []) ++ [(
      # https://github.com/NixOS/nixpkgs/pull/588625
      final.fetchpatch2 {
        name = "Fix-obs-dvd-screensaver.diff";
        url = "https://patch-diff.githubusercontent.com/raw/wimpysworld/obs-dvd-screensaver/pull/6.diff?full_index=1";
        hash = "sha256-OGZBg60zYG65OvxOm73X8ekS8Zh9ptZb0n2+c2PM9NY=";
      }
    )];
  });
in {
  obs-studio-plugins = prev.obs-studio-plugins // {
    inherit obs-dvd-screensaver;
  };
}
