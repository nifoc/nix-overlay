{
  description = "Collection of (useful) tools";
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.xz";

    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "aarch64-darwin"
        "x86_64-darwin"
        "x86_64-linux"
        "aarch64-linux"
      ];

      imports = [
        flake-parts.flakeModules.easyOverlay
      ];

      perSystem =
        {
          inputs',
          system,
          config,
          pkgs,
          lib,
          ...
        }:
        {
          packages =
            let
              inherit (pkgs) callPackage;

              callBeamPackage = pkgs.beamMinimalPackages.callPackage;

              callPythonPackage = pkgs.python3.pkgs.callPackage;
              callPython312Package = pkgs.python312.pkgs.callPackage;
            in
            {
              ai-robots-txt = callPackage ./packages/ai-robots-txt.nix { };
              anonymous-overflow = callPackage ./packages/anonymous-overflow.nix { };
              bulk-downloader-for-reddit = callPythonPackage ./packages/bulk-downloader-for-reddit.nix { };
              cfsolve = callPackage ./packages/cfsolve.nix { };
              cliclick = callPackage ./packages/cliclick.nix { };
              discord-downloader-go = callPackage ./packages/discord-downloader-go.nix { };
              fedifetcher = callPythonPackage ./packages/fedifetcher.nix { };
              fennel-ls = callPackage ./packages/fennel-ls.nix { };
              headscale-ui = callPackage ./packages/headscale-ui.nix { };
              octodns-desec = callPythonPackage ./packages/octodns-desec.nix { };
              octodns-ovh = callPythonPackage ./packages/octodns-ovh.nix { };
              phantomjs = callPackage ./packages/phantomjs.nix { };
              pinentry-swift = callPackage ./packages/pinentry-swift.nix { };
              q = callPackage ./packages/q.nix { };
              rift = callPackage ./packages/rift.nix { };
              slurp-gts = callPackage ./packages/slurp-gts.nix { };
              raspberry-pi4-uefi-fw = callPackage ./packages/raspberry-pi4-uefi-fw.nix { };
              tg-archive = callPython312Package ./packages/tg-archive.nix { };
              torrent-best-blocklist = callPackage ./packages/torrent-best-blocklist.nix { };
              vuetorrent = callPackage ./packages/vuetorrent.nix { };
              weewx = callPython312Package ./packages/weewx.nix { };
              weewx-proxy = callBeamPackage ./packages/weewx-proxy.nix { };
              wgephemeralpeer = callPackage ./packages/wgephemeralpeer.nix { };
            };

          overlayAttrs = config.packages;
        };

      flake = {
        overlay = inputs.self.overlays.default;
      };
    };
}
