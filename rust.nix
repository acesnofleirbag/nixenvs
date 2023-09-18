let pkgs = import <nixpkgs> { };

in pkgs.mkShell {
  name = "nix-rust";

  nativeBuildInputs = with pkgs; [
    rustup
    rustc
    cargo
    rustfmt
    rust-analyzer
    clippy
    gdb
  ];
}
