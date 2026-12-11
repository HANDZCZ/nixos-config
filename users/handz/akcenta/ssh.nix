{ user-info, ... }:

{
  home-manager.users.${user-info.name}.programs.ssh = {
    settings = {
      "ocpstf.akcenta.dev".user = "najmanj";
    };
  };
}
