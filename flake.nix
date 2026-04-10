{
  description = "Allium CLI - CLI for checking Allium specification files";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          allium = pkgs.rustPlatform.buildRustPackage rec {
            pname = "allium";
            version = "3.0.3";

            src = pkgs.fetchFromGitHub {
              owner = "juxt";
              repo = "allium-tools";
              rev = "v${version}";
              hash = "sha256-Gr/bGY0kTo+Cgy6MoenkRYRHwMKzjP9hac0/qXOT70A=";
            };

            cargoLock.lockFile = "${src}/Cargo.lock";

            # Only build the CLI binary, not the WASM crate
            cargoBuildFlags = [ "-p" "allium-cli" ];
            cargoTestFlags = [ "-p" "allium-cli" "-p" "allium-parser" ];

            passthru.tests.version = pkgs.testers.testVersion {
              package = self.packages.${system}.allium;
            };

            meta = {
              description = "CLI for checking Allium specification files";
              homepage = "https://github.com/juxt/allium-tools";
              license = pkgs.lib.licenses.mit;
              mainProgram = "allium";
            };
          };

          default = self.packages.${system}.allium;
        }
      );

      checks = forAllSystems (
        system:
        {
          version = self.packages.${system}.allium.passthru.tests.version;
        }
      );
    };
}
