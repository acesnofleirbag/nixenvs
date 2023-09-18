let
  pkgs = import <nixpkgs> {
    config = {
      allowUnfree = true;
    };
  };

in
pkgs.mkShell {
  name = "nix-node";

  nativeBuildInputs = with pkgs; [
    nodejs-18_x
    nodePackages.typescript
    nodePackages.typescript-language-server
    nodePackages.intelephense
  ];
}
