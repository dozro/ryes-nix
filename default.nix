{
    modules = {
        ryeConfigFiles = ./modules/config-files/default.nix;
        mole-cleaner = ./modules/programs/mole-cleaner.nix;
        fish-greet = ./home-modules/integrations/fish/fish-greet.nix;
    };
    homeModules = {
        mole-cleaner = ./home-modules/programs/mole-cleaner.nix;
        fish-greet = ./home-modules/integrations/fish/fish-greet.nix;
        git-lfs = ./home-modules/programs/git/lfs.nix;
    };
    packages = pkgs: import ./pkgs { inherit pkgs; };
}