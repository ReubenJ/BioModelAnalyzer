{
  inputs = {
    utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, utils }: utils.lib.eachDefaultSystem (system:
    let
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      pkgs.${system}.bma = pkgs.buildDotnetModule {
        pname = "hello";
        version = "0.0.1";
        src = ./. ;
        nugetDeps = ./deps.nix;#"/crucial/Projects/ConsoleApp/deps.nix";
        dotnet-sdk = pkgs.dotnetCorePackages.sdk_8_0;
        dotnet-runtime = pkgs.dotnetCorePackages.runtime_8_0;

        projectFile = "ConsoleApp.csproj";
        executables = [ "ConsoleApp" ];
      };
      # devShell = pkgs.mkShell {
      #   buildInputs = with pkgs; [
      #     bma
      #   ];
      # };
      packages.${system}.default = self.packages.${system}.bma;
    }
  );
}
