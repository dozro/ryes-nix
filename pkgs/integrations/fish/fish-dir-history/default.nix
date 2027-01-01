{ lib, pkgs, ... }:

pkgs.stdenvNoCC.mkDerivation {
  pname = "fish-dir-history";
  version = "0.1.0";

  dontUnpack = true;

  nativeBuildInputs = [ pkgs.fish ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/fish/vendor_functions.d
    cat > $out/share/fish/vendor_functions.d/dir-history.fish << 'EOF'
    function __per_dir_history --on-variable PWD
        # Turn the current path into a safe filename
        set -l dir_name (string replace -a '/' '_' (string trim -l -c '/' "$PWD"))
        set -gx fish_history "dir_$dir_name"
    end
    EOF

    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    fish --no-config -c "set -p fish_function_path $out/share/fish/vendor_functions.d; functions -q __per_dir_history"
  '';

  meta = {
    description = "Autoloaded Fish function: fish-dir-history";
    platforms = lib.platforms.unix;
  };
}
