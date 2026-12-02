{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.settings.permissions = {
      "read" = {
        "*" = "allow";
        "*.jks" = "deny";
        "*.key" = "deny";
        "*.p12" = "deny";
        "*.pem" = "deny";
        "*.pfx" = "deny";
        "*_dsa" = "deny";
        "*_ecdsa" = "deny";
        "*_ed25519" = "deny";
        "*_rsa" = "deny";
        "~/.config/sops/age/*" = "deny";
        "~/.local/share/atuin/*" = "deny";
        "~/.ssh/*id_*" = "deny";
        "~/.ssh/*id_*.pub" = "ask";
      };
    };
  };
}
