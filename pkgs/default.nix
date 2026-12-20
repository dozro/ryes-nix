{pkgs, ...}:
{
    vscode-extensions = {
            vue = {
                volar = pkgs.callPackage ./vscode/extensions/vue.nix { };
            };
        };
}