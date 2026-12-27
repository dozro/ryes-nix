{ pkgs }: {
  vscode-extensions = pkgs.callPackage ./vscode/extensions { };
  atporto = pkgs.callPackage ./atproto { };
}
