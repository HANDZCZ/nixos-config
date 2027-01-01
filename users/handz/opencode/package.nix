{ user-info, pkgs, lib, inputs, hm-config, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
  jailed-agents-lib = inputs.jailed-agents.lib.${system};
  inherit (jailed-agents-lib) makeJailedOpencode2;
  inherit (jailed-agents-lib.internals) jail;

  base-opencode-pkg-cfg = {
    name = "opencode";

    # NOTE: needed for flake development and checking
    enableNix = true;

    # basic packages that agents use
    extraPkgs = with pkgs; [
      python3
      yq
    ];

    extraReadonlyDirs = [
      # NOTE: keys are stored in ~/.ssh/git so we are fine
      "~/.config/git"
      "~/.ssh/config"
      "~/.ssh/known_hosts"

      # allow access to all installed programs + /nix/store (where they are located) handled by enableNix
      "/run/current-system/sw/bin"
      "/etc/profiles/per-user/${user-info.name}/bin"
    ];
    extraJailOptions = with jail.combinators; [
      # add PATHs from host to jail PATH -> allow access to all installed programs
      (add-path "/run/current-system/sw/bin")
      (add-path "/etc/profiles/per-user/${user-info.name}/bin")

      # create the required folders that may not exist
      (add-runtime /* bash */ ''
        mkdir -p ~/.opencode
        mkdir -p ~/.local/share/opencode
        mkdir -p ~/.local/state/opencode
        mkdir -p ~/.cache/opencode
      '')
    ];
  };

  opencode-pkg = makeJailedOpencode2 base-opencode-pkg-cfg;

  # NOTE: unsafe because it allows access to entire HOME
  #       read access control relies only on opencode permissions which can be leaky
  unsafe-opencode-pkg = makeJailedOpencode2 (lib.recursiveUpdate base-opencode-pkg-cfg {
    name = "opencode-unsafe";
    extraReadonlyDirs = base-opencode-pkg-cfg.extraReadonlyDirs ++ [
      # potentially dangerous
      "~/"
    ];
  });
in {
  home-manager.users.${user-info.name} = {
    home.packages = lib.optional hm-config.programs.opencode.enable unsafe-opencode-pkg;
    programs.opencode.package = opencode-pkg;
  };
}
