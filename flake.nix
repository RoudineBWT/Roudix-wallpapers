{
  description = "Extra wallpapers for Roudix";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAll = f: nixpkgs.lib.genAttrs systems (s: f nixpkgs.legacyPackages.${s});
      list = import ./wallpapers.nix;
      mk = pkgs: pkgs.callPackage ./package.nix { inherit list; };
    in
    {
      packages = forAll (pkgs: { default = mk pkgs; roudix-wallpapers = mk pkgs; });

      overlays.default = final: _prev: { roudix-wallpapers = mk final; };

      # Installs the package (GNOME picker + KDE wallpapers)
      nixosModules.default = { pkgs, ... }: {
        environment.systemPackages = [ (mk pkgs) ];
      };
    };
}
