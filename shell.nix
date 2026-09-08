let
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/a50ab42bfe17b6cb772d43a8b9c8fef9d650c556.tar.gz";
    sha256 = "sha256-rqSeHvC2lRgFBWLbfTNZrd+XIsgL8jYQo+KANn4Je/Y=";
  };
  pkgs = import nixpkgs { };
in
pkgs.mkShellNoCC {
  packages = [ pkgs.zola ];
}
