{ pkgs }: {
  vscode-extensions = pkgs.callPackage ./vscode/extensions { };
  atporto = pkgs.callPackage ./atproto { };
  tools = pkgs.callPackage ./tools { };
  silly = pkgs.callPackage ./silly { };
}
