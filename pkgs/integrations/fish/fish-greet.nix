{
  lib,
  stdenvNoCC,
  fish,
  coreutils,
}:
stdenvNoCC.mkDerivation {
  pname = "fish-greet";
  version = "1.0.0";

  dontUnpack = true;

  nativeBuildInputs = [ fish ];

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/share/fish/vendor_functions.d"
    cat > "$out/share/fish/vendor_functions.d/greet.fish" <<'EOF'
    function greet --description "Greet someone using Nix coreutils"
      set -l name (test (count $argv) -gt 0; and echo $argv[1]; or echo "world")
      ${coreutils}/bin/printf "Hello, %s!\n" "$name"
    end
    EOF

    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    fish -n "$out/share/fish/vendor_functions.d/greet.fish"
    runHook postInstallCheck
  '';

  meta = {
    description = "Fish autoloaded greet function";
    license = lib.licenses.unlincense;
    platforms = lib.platforms.unix;
  };
}