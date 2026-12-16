{ user-info, ... }:

{
  home-manager.users.${user-info.name}.programs.ssh = {
    settings = {
      "ocpstf.akcenta.dev".user = "najmanj";
      "ai-spark-01.akcenta.dev".user = "loc";
      "bastion.ocp-mgmt.akcenta.dev".user = "najmanj";
    };
  };
}
