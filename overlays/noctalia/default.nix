inputs: final: prev: {
  noctalia = prev.noctalia.overrideAttrs (prevAttrs: {
    patches = (prevAttrs.patches or []) ++ [
      ./Increase-clipboard-panel-width.diff
    ];
  });
}
