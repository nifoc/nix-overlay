{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
buildGoModule rec {
  pname = "wgephemeralpeer";
  version = "1.0.7";

  src = fetchFromGitHub {
    owner = "mullvad";
    repo = "wgephemeralpeer";
    rev = "v${version}";
    hash = "sha256-szoy+F1ppbUwNP4HUu+3rpq4rPyQzlFjYZcUEqUS4Eg=";
  };

  vendorHash = null;

  meta = {
    description = "Mullvad Post-Quantum-secure WireGuard tunnels for vanilla WireGuard and custom integrations";
    homepage = "https://github.com/mullvad/wgephemeralpeer";
    license = lib.licenses.gpl3;
    mainProgram = "mullvad-upgrade-tunnel";
  };
}
