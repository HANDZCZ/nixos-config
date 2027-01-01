{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.nx.permissions.rules = [{
      actions = [ "read" "shell" "edit" "grep" ];
      ask = [
        "*.jks*"
        "*.key*"
        "*.p12*"
        "*.pem*"
        "*.pfx*"
        "*_dsa*"
        "*_ecdsa*"
        "*_ed25519*"
        "*_rsa*"
        "*.config/sops/age*"
        "*.local/share/atuin*"
        "*.ssh/*id_*"
        "*.git*"
        "*.kube/*"
      ];
      priority = 150000;
    }];
  };
}
