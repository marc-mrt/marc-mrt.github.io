{
  description = "marc-mrt.github.io: development shell";

  # This branch has Hugo 0.152.2, the version .github/workflows builds with.
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

  outputs = { nixpkgs, ... }: {
    devShells = nixpkgs.lib.genAttrs [ "x86_64-linux" ] (system:
      let pkgs = nixpkgs.legacyPackages.${system}; in {
        default = pkgs.mkShellNoCC { packages = [ pkgs.hugo ]; };
      });
  };
}
