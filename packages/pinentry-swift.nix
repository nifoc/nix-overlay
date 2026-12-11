{
  stdenv,
  fetchurl,
}:
stdenv.mkDerivation rec {
  pname = "pinentry-swift";
  version = "0.0.3";

  src = fetchurl {
    url = "https://github.com/kingwkb/pinentry-swift/releases/download/v${version}/pinentry-swift-v${version}.tar.gz";
    sha256 = "sha256-QoXwSlG7QqxJ4rFIFGxBm19GRE1rYUNhIxCC+1YtyxQ=";
  };

  unpackPhase = ''
    tar xzf $src
  '';

  dontStrip = true;

  installPhase = ''
    runHook preInstall
    install -D pinentry-swift $out/bin/pinentry-swift
    runHook postInstall
  '';

  meta = {
    description = "Securely unlock GPG keys with Touch ID. A native macOS pinentry tool written in Swift.";
    homepage = "https://github.com/kingwkb/pinentry-swift";
    mainProgram = "pinentry-swift";
  };
}
