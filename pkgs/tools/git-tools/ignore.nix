{ lib
, buildGoModule
, fetchFromGitHub
, git
, protobuf
, protoc-gen-go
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
  subPackages = [ "cmd/git-ignore" ];

  # for code generation
  preBuild = ''
    go generate ./internal/pkg/commonStrings/version.go
  '';

  postInstall = ''
    mv "$out/bin/git-ignore" "$out/bin/git-ignore-tool"
    ln -s "$out/bin/git-ignore-tool" "$out/bin/git-ignore"
    ln -s "$out/bin/git-ignore-tool" "$out/bin/git-unignore"
    ln -s "$out/bin/git-ignore-tool" "$out/bin/git-untrack-ignored"
  '';

  vendorHash = "sha256-RNw7wMaFxy2158GSMAAiu+tCQZ5abH7zO3dZsRNiOSY=";

  meta = {
    description = "Go Cli to make ignoring files more intuitive";
    license = lib.licenses.gpl3;
    mainProgram = "git-ignore";
  };
})
