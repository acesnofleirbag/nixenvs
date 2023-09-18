let pkgs = import <nixpkgs> { };

in pkgs.mkShell {
  name = "nix-php";

  nativeBuildInputs = with pkgs; [
    php81
    php81Packages.composer
  ];
}
