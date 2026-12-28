{
  buildGoModule,
  fetchFromGitHub,
  lib,
}:

buildGoModule (finalAttrs: {
  pname = "crtui";
  version = "0.4.1";

  src = fetchFromGitHub {
    owner = "ksckaan1";
    repo = "crtui";
    tag = "v${finalAttrs.version}";
    hash = "sha256-+dkmXHSZALS0Id1K+/iiya+rgpCnPfeBUjShN3okhqs=";
  };

  vendorHash = "sha256-7XEoEuU/pzMSNzeCSQh014Kbc7Q00q/URD5FXYM21fc=";

  preCheck = ''
    # Fix non-writable home
    export HOME="$(mktemp -d)"
  '';

  # No internet connection in sandbox
  checkFlags = [
    "-skip" "TestUpdateService_CheckForUpdate|TestUpdateCheckClient_GetLatestRelease"
  ];

  meta = {
    description = "A terminal-based TUI tool for managing container registries";
    homepage = "https://github.com/ksckaan1/crtui";
    changelog = "https://github.com/ksckaan1/crtui/releases";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    mainProgram = "crtui";
  };
})
