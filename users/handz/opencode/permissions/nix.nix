{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.nx.permissions.rules = [{
      actions = [ "shell" ];
      allow = [
        "nix --version"
        "nixfmt *"
        "nix fmt *"
        "nix help"
        "nix help *"
        "nix search *"
        "nix log *"
        "nix flake check --no-build"
        "nix flake info *"
        "nix flake show *"
        "nix flake metadata *"
        "nix flake prefetch *"
        "nix derivation show *"
        "nix path-info --read-only --no-write-lock-file -- *"
        "nix profile list *"
        "nix profile history *"
        "nix registry list"
        "nix registry list *"
        "nix store gc --dry-run"
        "nix store diff-closures -- *"
        "nix store ls *"
        "nix store cat *"
        "nix store info *"
        "nix store prefetch-file *"
        "nix config show *"
        "nix why-depends --read-only --no-write-lock-file -- *"
        "nix-store --help"
        "nix-store --gc --print-roots"
        "nix-store --gc --print-live"
        "nix-store --gc --print-dead"
        "nix-inspect *"
      ];
    }];
  };
}
