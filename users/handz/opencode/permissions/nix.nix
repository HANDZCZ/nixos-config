{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.settings.permissions."shell" = {
      "nix --version" = "allow";
      "nixfmt *" = "allow";
      "nix fmt *" = "allow";
      "nix help" = "allow";
      "nix help *" = "allow";
      "nix search *" = "allow";
      "nix log *" = "allow";
      "nix flake check --no-build" = "allow";
      "nix flake info *" = "allow";
      "nix flake show *" = "allow";
      "nix flake metadata *" = "allow";
      "nix flake prefetch *" = "allow";
      "nix derivation show *" = "allow";
      "nix path-info --read-only --no-write-lock-file -- *" = "allow";
      "nix profile list *" = "allow";
      "nix profile history *" = "allow";
      "nix registry list" = "allow";
      "nix registry list *" = "allow";
      "nix store gc --dry-run" = "allow";
      "nix store diff-closures -- *" = "allow";
      "nix store ls *" = "allow";
      "nix store cat *" = "allow";
      "nix store info *" = "allow";
      "nix store prefetch-file *" = "allow";
      "nix config show *" = "allow";
      "nix why-depends --read-only --no-write-lock-file -- *" = "allow";
      "nix-store --help" = "allow";
      "nix-store --gc --print-roots" = "allow";
      "nix-store --gc --print-live" = "allow";
      "nix-store --gc --print-dead" = "allow";
      "nix-inspect *" = "allow";
    };
  };
}
