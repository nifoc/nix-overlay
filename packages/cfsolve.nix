{
  lib,
  rustPlatform,
  fetchFromGitHub,
  cmake,
  git,
}:
rustPlatform.buildRustPackage rec {
  pname = "cfsolve";
  version = "0-unstable-2026-12-15";

  src = fetchFromGitHub {
    owner = "chris124567";
    repo = pname;
    rev = "044267b64ebf52c35fd0e8d1779e701b4d8a45cc";
    hash = "sha256-88J2GGAS7nc6nqiRZnh8IWOhXYISYVgyaWgKbrbye/Y=";
  };

  cargoHash = "sha256-iJHXSsXVHGW1smklSNu2Ymk/IBYv3l9zaF0Fazdte4c=";

  nativeBuildInputs = [
    cmake
    git
    rustPlatform.bindgenHook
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
