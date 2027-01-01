{ pkgs }: {
  vscode-extensions = pkgs.callPackage ./vscode/extensions { };
  atporto = pkgs.callPackage ./atproto { };
  tools = pkgs.callPackage ./tools { };
  silly = pkgs.callPackage ./silly { };
  fish-dir-history = pkgs.callPackage ./integrations/fish/fish-dir-history {};
}
