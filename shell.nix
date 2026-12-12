{
  pkgs ? import ./nixpkgs.nix,
}:

pkgs.mkShellNoCC {
  packages = [
    pkgs.zola
    pkgs.autocorrect
  ];
}
