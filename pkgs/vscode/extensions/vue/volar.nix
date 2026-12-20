{ pkgs }:

pkgs.vscode-utils.buildVscodeMarketplaceExtension {
  mktplcRef = {
    name = "volar";
    publisher = "Vue";
    version = "3.4.3";
    sha256 = "sha256-K2HPLIztkGaZhE/u7ld4cn5p5mbq3Fea29QhFIapLNU=";
    # sha256 = pkgs.lib.fakeHash; # temporary placeholder
  };
  meta = with pkgs.lib; {
    description = "Vue Volar extension for VS Code";
  };
}