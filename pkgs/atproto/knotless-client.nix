{
  lib,
  rustPlatform,
  fetchzip,
  pkg-config,
  openssl,
  zstd,
}:

rustPlatform.buildRustPackage rec {
  pname = "knotless-client";
  version = "0.21.0";

  src = fetchzip {
    url = "https://knotless.dev/chadtmiller.com/knotless/archive/v${version}.zip";
    hash = "sha256-6Nf5tEoiKz0SiM5D8q3/i7rtNJhtGnC415b82ZB126g=";
  };

  cargoHash = "sha256-mue4Lx1wq66/x1O59CZQpqpEaCVluMZ4aOeSifhYDvs=";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [
    openssl
    zstd
  ];
  env = {
    RUSTC_BOOTSTRAP = "1";
  };

  cargoBuildFlags = [
    "--ignore-rust-version"
    "-p knotless"
  ];

  meta = {
    description = "Knotless CLI, git-remote helper, and MCP agent for repositories";
    homepage = "https://knotless.dev";
    license = with lib.licenses; [ mit ];
    maintainers = [ ];
    mainProgram = "knotless";
    platforms = lib.platforms.all;
  };
}