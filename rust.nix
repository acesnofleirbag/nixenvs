let pkgs = import <nixpkgs> {};

in pkgs.mkShell {
  name = "nix-rust";

  nativeBuildInputs = with pkgs; [
    rustc
    cargo
    rustfmt
    rust-analyzer
    clippy
  ];
}
