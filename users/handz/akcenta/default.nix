{ lib, user-info, pkgs, ... }:

{
  imports = removeAttrs (builtins.readDir ./.) [ "default.nix" ]
    |> lib.mapAttrsToList (name: _: import ./${name});

  home-manager.users.${user-info.name} = {
    home.packages = with pkgs; [
      openshift
      kubectl
      kubectx
      kustomize
      (wrapHelm kubernetes-helm {
        plugins = with pkgs.kubernetes-helmPlugins; [
          helm-diff
          helm-git
        ];
      })
      kubeconform
      fluxcd
      talosctl
      crtui
    ];
  };
}
