{ pkgs }:

pkgs.vscode-utils.buildVscodeMarketplaceExtension {
  mktplcRef = {
    name = "volar";
    publisher = "Vue";
    version = "3.4.3";
    sha256 = pkgs.lib.fakeHash; # temporary placeholder
  };
  meta = with pkgs.lib; {
    description = "Vue Volar extension for VS Code";
  };
}