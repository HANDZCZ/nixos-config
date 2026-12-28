{
  buildGoModule,
  fetchFromGitHub,
  lib,
}:

buildGoModule (finalAttrs: {
  pname = "crtui";
  version = "git-${lib.sources.shortRev finalAttrs.src.rev}";

  src = fetchFromGitHub {
    owner = "HANDZCZ";
    repo = "crtui";
    rev = "55446daeb411aba0eda1b15a14e41e7843b16013";
    hash = "sha256-cBlA1dWHe1iTUPzV68Y3upQEMlpi7Dc2AOXZCktVZqQ=";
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
