{ lib }:

let
  domain = "handz.eu.org";
  designation = "ol";
  local-domain = "${designation}.${domain}";

  mkMachineEntry = { name, ... }@args: {
    ${name} = {
      fqdn = "${lib.toLower name}.${designation}.machine";
      services = {};
    } // lib.removeAttrs args [ "name" ];
  };
in rec {
  dns = {
    primary = {
      inherit (services.technitium) domains ip;
    };
  };

  services = {
    technitium = {
      ip = "10.10.5.25";
      domains = [
        "technitium.${local-domain}"
      ];
    };
  };

  hosts = {}
    // mkMachineEntry {
      name = "Athena";
      services = {
        inherit (services)
          technitium;
      };
    };

  vms = {};
}
