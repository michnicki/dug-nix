{
  description = "A powerful global DNS propagation checker";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    dug-src = {
      url = "git+https://git.unfrl.com/Unfrl/dug.git";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, flake-utils, dug-src }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages.dug = pkgs.buildDotnetModule rec {
          pname = "dug";
          version = "0.0.9";

          src = dug-src;

          projectFile = "cli/dug.csproj";
          testProjectFile = "cli.tests/XUnit/cli.tests.csproj";

          nugetDeps = ./deps.json;

          dotnet-sdk = pkgs.dotnetCorePackages.sdk_10_0;
          dotnet-runtime = pkgs.dotnetCorePackages.runtime_10_0;

          postPatch = ''
            substituteInPlace cli.tests/XUnit/cli.tests.csproj \
              --replace-fail '../cli/dug.csproj' '../../cli/dug.csproj' \
              --replace-fail '<TargetFramework>net6.0</TargetFramework>' '<TargetFramework>net10.0</TargetFramework>'
          '';

          meta = with pkgs.lib; {
            description = "A powerful global DNS propagation checker";
            homepage = "https://git.unfrl.com/Unfrl/dug";
            license = licenses.mit;
            platforms = platforms.linux ++ platforms.darwin;
            mainProgram = "dug";
          };
        };

        packages.default = self.packages.${system}.dug;

        devShells.default = pkgs.mkShell {
          buildInputs = [
            pkgs.dotnetCorePackages.sdk_10_0
          ];
        };
      }
    );
}
