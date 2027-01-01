{ user-info, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode.nx.permissions.rules = [{
      actions = [ "external_directory" ];
      allow = [
        "/nix/store/*"
        "~/.local/share/opencode/*"
        "/tmp/*"
      ];
    }];
  };
}
