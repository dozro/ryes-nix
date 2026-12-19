{
    modules = {
        ryeConfigFiles = ./modules/config-files/default.nix;
        mole-cleaner = ./modules/programs/mole-cleaner.nix;
    };
    homeModules = {
        mole-cleaner = ./home-modules/programs/mole-cleaner.nix;
    };
}