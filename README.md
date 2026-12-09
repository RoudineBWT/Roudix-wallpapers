# roudix-wallpapers

Extra wallpapers for [Roudix](https://github.com/RoudineBWT/Roudix), kept out of the main repo so it stays light.
2560×1440 PNG, GNOME picker entries + KDE wallpaper packages.

## Use

```nix
# flake.nix
inputs.roudix-wallpapers = {
  url = "github:RoudineBWT/roudix-wallpapers";
  inputs.nixpkgs.follows = "nixpkgs";
};

# in a NixOS module
imports = [ inputs.roudix-wallpapers.nixosModules.default ];
```

Or only the package: `inputs.roudix-wallpapers.packages.${system}.default`.

## Add a wallpaper

1. Put `wallpapers/roudix-<id>.png` (2560×1440).
2. Add `{ id = "<id>"; name = "<Name>"; }` to `wallpapers.nix`.

Do not use Git LFS: GitHub flake tarballs do not contain LFS content.
