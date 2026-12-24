{
  lib,
  rustPlatform,
  fetchFromGitHub,
  cmake,
  git,
  pkg-config,
  zstd,
}:
rustPlatform.buildRustPackage rec {
  pname = "cfsolve";
  version = "0-unstable-2026-12-22";

  src = fetchFromGitHub {
    owner = "chris124567";
    repo = pname;
    rev = "f813133468ccc35bbda117607b014454b29adcf7";
    hash = "sha256-n8h3DHuXy4KG29S5KotuG0dozrjjRiorpSd094/PHSc=";
  };

  cargoHash = "sha256-iJHXSsXVHGW1smklSNu2Ymk/IBYv3l9zaF0Fazdte4c=";

  buildInputs = [
    zstd
  ];

  nativeBuildInputs = [
    cmake
    git
    pkg-config
    rustPlatform.bindgenHook
    rustPlatform.cargoSetupHook
  ];

  doCheck = false;

  postInstall = ''
    mkdir -p "$out/share"
    cp -r profiles "$out/share"
  '';

  meta = {
    description = "Cloudflare turnstile and challenge page solver in Rust";
    homepage = "https://github.com/chris124567/cfsolve";
    license = lib.licenses.mit;
    platforms = [
      "x86_64-darwin"
      "aarch64-darwin"
      "aarch64-linux"
      "x86_64-linux"
    ];
    mainProgram = "challenge";
  };
}
