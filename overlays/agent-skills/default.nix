inputs: final: prev: let
  # FIXME: What is this abomination
  #        This was all needed only because getFlake just must have a narHash
  #        so it got it's narHash, ENJOY!
  # Flake repo path (gives /nix/store/ path)
  path = "${./.}";
  # Get flake repo hash
  hash = final.runCommandLocal "agent-skills-hash" { nativeBuildInputs = [ final.nix ]; }
    "nix --extra-experimental-features nix-command hash path ${path} --sri > $out"
    |> (f: builtins.readFile f)
    |> final.lib.escapeURL;
  # Load the flake with the hash
  flake = builtins.getFlake (builtins.unsafeDiscardStringContext "path:${path}?narHash=${hash}");
in {
  ai-agents.skills = flake.skills;
}
