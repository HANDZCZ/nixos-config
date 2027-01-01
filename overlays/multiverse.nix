inputs: final: prev: let
  pins = {
    opencode = "2.4.1";
    niri = "26.12";
  };
in
  inputs.multiverse.lib.pinOverlay {
    inherit pins;
    config.allowUnfree = true;
  } final prev
  |> prev.lib.mapAttrs (name: pinned-pkg: let
      stable-pkg = prev.${name};
      check = prev.lib.versionAtLeast stable-pkg.version pinned-pkg.version;
    in
      prev.lib.warnIf check "${name} version is >= ${pinned-pkg.version}" pinned-pkg
  )

