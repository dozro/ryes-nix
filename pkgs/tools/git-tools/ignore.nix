{ lib
, buildGoModule
, fetchFromGitHub
}:

buildGoModule (finalAttrs: {
  pname = "git-ignore";
  version = "0.0.2";

  src = fetchFromGitHub {
    owner = "dozro";
    repo = "git-ignore-tool";
    tag = "v${finalAttrs.version}";
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  };

  vendorHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

  meta = {
    description = "Go Cli to make ignoring files more intuitive";
    license = lib.licenses.gpl3;
    mainProgram = "git-ignore";
  };
})
