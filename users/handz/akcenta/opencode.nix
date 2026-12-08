{ user-info, lib, ... }:

{
  home-manager.users.${user-info.name} = {
    programs.opencode = {
      nx = {
        bundles = {
          devops-security-skills = {
            enable = true;
            skills.include = let
              skills = [
                "git-workflow|semantic-versioning|dns-management" # basics
                "disaster-recovery|incident-management|runbook-creation" # basic compliance
                # ".+\-compliance" # turn on when needed
                "github-actions|gitlab-ci|argocd-gitops" # ci-cd and gitops
                "helm-charts|kubernetes-ops|kustomize|openshift" # k3s, ocp, heml, ...
                "postgresql|redis" # databases
                #"servers/performance-tuning|ssh-configuration|systemd-services" # servers
                "incident-response"
                "container-scanning" # security
                "hashicorp-vault" # secrets
              ];
              inner_regex = skills |> lib.concatStringsSep "|";
            in [ "./(${inner_regex})" ];
          };
        };
      };
    };
  };
}
