let pkgs = import <nixpkgs> { };

in pkgs.mkShell {
  name = "nix-python";

  nativeBuildInputs = with pkgs; [
    python310
    python310Packages.pip
    python310Packages.jedi-language-server
  ];
}
