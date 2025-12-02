{
  description = "Google Style Guides packaged for APM";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    apm.url = "github:lessuseless-systems/apm";
    # apm.url = "path:/persist/home/lessuseless/Projects/Orgs/lessuseless-systems/apm";
  };

  outputs =
    {
      self,
      nixpkgs,
      apm,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          apm.packages.${system}.default
        ];

        shellHook = ''
          echo "🚀 apm-google-styleguides development environment"
        '';
      };
    };
}
