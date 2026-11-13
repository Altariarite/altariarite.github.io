{
  pkgs ? import ./nixpkgs.nix,
}:

pkgs.stdenvNoCC.mkDerivation {
  pname = "altariarite-blog";
  version = "1.0.0";

  src = pkgs.lib.cleanSourceWith {
    src = ./.;
    filter =
      path: type:
      pkgs.lib.cleanSourceFilter path type
      && !(builtins.elem (baseNameOf path) [
        ".jj"
        ".direnv"
        ".lsp"
        "public"
        "result"
      ])
      && !(pkgs.lib.hasPrefix "result-" (baseNameOf path));
  };

  nativeBuildInputs = [ pkgs.zola ];

  dontConfigure = true;
  dontInstall = true;

  buildPhase = ''
    runHook preBuild
    zola build --output-dir "$out"
    runHook postBuild
  '';
}
