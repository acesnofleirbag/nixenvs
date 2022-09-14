let pkgs = import <nixpkgs> {};

in pkgs.mkShell {
  name = "nix-node";

  nativeBuildInputs = with pkgs; [
    nodejs-14_x
    nodePackages.typescript
    nodePackages.typescript-language-server
  ];
}
