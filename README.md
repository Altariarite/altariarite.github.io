# Blog

Zola and its dependencies are pinned in `nixpkgs.nix`. Both the local shell
and GitHub Pages build use this pin (Zola 0.22.1, compatible with Serene 5.6.3).

Initialize the theme after cloning:

```sh
git submodule update --init --recursive
```

Preview locally:

```sh
nix-shell --run 'zola serve'
```

Build the same site that CI builds:

```sh
nix-build
```

Lint or format Chinese/English typography with AutoCorrect:

```sh
nix-shell --run 'autocorrect --lint content/'
nix-shell --run 'autocorrect --fix content/'
```

The generated site is available in `result/`. No global Zola installation is
needed. A newer global Zola can have incompatible template syntax, so use the
Nix commands above for this site.

`templates/home.html` overrides Serene's homepage to make the profile name
optional, as documented by the theme. Review this override when updating Serene.

GitHub Actions builds with Nix and uploads `result/` to GitHub Pages when `main`
is pushed. The theme stays pinned to the repository's submodule commit.
