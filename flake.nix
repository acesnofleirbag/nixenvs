{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; config = { allowUnfree = true; }; };

      envs = with pkgs; {
        node = [
          nodejs-18_x
          nodePackages.typescript
          nodePackages.typescript-language-server
          nodePackages.intelephense
        ];
        php = [
          php81
          php81Packages.composer
        ];
        python = [
          python310
          python310Packages.pip
          python310Packages.jedi-language-server
        ];
        rust = [
          rustup
          rustc
          cargo
          rustfmt
          rust-analyzer
          clippy
          gdb
        ];
      };

      makeShell = lang: deps: pkgs.mkShell {
        packages = deps;

        shellHook = ''
          echo "== ${lang} nix environment started =="
        '';
      };
    in
    {
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixpkgs-fmt;

      devShells.${system} = builtins.mapAttrs makeShell envs;
    };
}
# https://tonyfinn.com/blog/nix-from-first-principles-flake-edition/nix-1-nix-guide-overview/
