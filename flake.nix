{
  description = "Simple Python calculator with Nix flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        pythonEnv = pkgs.python312.withPackages (ps: with ps; [
          pytest
        ]);

        app = pkgs.writeShellApplication {
          name = "calculator";
          runtimeInputs = [ pythonEnv ];
          text = ''
            python ${./app/main.py}
          '';
        };

        runTests = pkgs.writeShellApplication {
          name = "run-tests";
          runtimeInputs = [ pythonEnv ];
          text = ''
            cd ${./.}
            echo "Running unit tests..."
            python -m pytest tests/ -v
          '';
        };

      in
      {
        apps.default = {
          type = "app";
          program = "${app}/bin/calculator";
        };

        apps.tests = {
          type = "app";
          program = "${runTests}/bin/run-tests";
        };

        devShells.default = pkgs.mkShell {
          buildInputs = [ pythonEnv ];
        };
      }
    );
}
