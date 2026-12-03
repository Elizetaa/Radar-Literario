{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }: {
    devShells.x86_64-linux.default =
      let
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
      in
      pkgs.mkShell {
        packages = with pkgs; [
          (python313.withPackages (ps: with ps; [
            pydantic
            sqlalchemy
            fastapi
        ]))
        go
        gopls
        gotools
        delve
        golangci-lint
        dbeaver-bin
        nodejs_26
        ];
      };
  };
}