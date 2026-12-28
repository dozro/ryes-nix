{ lib
, buildGoModule
, fetchFromGitHub
, git
}:

buildGoModule (finalAttrs: {
  pname = "git-ignore";
  version = "0.0.2";

  src = fetchFromGitHub {
    owner = "dozro";
    repo = "git-ignore-tool";
    tag = "v${finalAttrs.version}";
    hash = "sha256-QM0SWB7CM4JEsJ63Js7iEulxE8PNaQGUDj3vydIuXLY=";
  };
  runtimeInputs = [
    git
  ];

  vendorHash = "sha256-RNw7wMaFxy2158GSMAAiu+tCQZ5abH7zO3dZsRNiOSY=";

  meta = {
    description = "Go Cli to make ignoring files more intuitive";
    license = lib.licenses.gpl3;
    mainProgram = "git-ignore";
  };
})
