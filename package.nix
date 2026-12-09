{ lib, stdenvNoCC, imagemagick, writeText, list }:

let
  img = w: ./wallpapers + "/roudix-${w.id}.png";

  # KDE wallpaper package metadata
  meta = w: writeText "roudix-${w.id}-metadata.json" (builtins.toJSON {
    KPlugin = {
      Authors = [ { Name = "Roudix"; } ];
      Id = "Roudix${w.name}";
      License = "AGPL-3.0+";
      Name = "Roudix ${w.name}";
      Version = "1.0";
    };
    KPackageStructure = "Wallpaper/Images";
    X-KDE-PluginInfo-Name = "Roudix${w.name}";
  });

  # GNOME picker
  xml = writeText "roudix-wallpapers.xml" ''
    <?xml version="1.0" encoding="UTF-8"?>
    <!DOCTYPE wallpapers SYSTEM "gnome-wp-list.dtd">
    <wallpapers>
    ${lib.concatMapStrings (w: ''
      <wallpaper deleted="false">
        <name>Roudix ${w.name}</name>
        <filename>/run/current-system/sw/share/backgrounds/roudix/roudix-${w.id}.png</filename>
        <options>zoom</options>
        <shade_type>solid</shade_type>
        <pcolor>#14100D</pcolor>
        <scolor>#14100D</scolor>
      </wallpaper>
    '') list}
    </wallpapers>
  '';

  install = w: ''
    # GNOME: libpng/librsvg crash workaround (no metadata, RGB 8 bit)
    convert ${img w} -strip -define png:color-type=2 -depth 8 \
      $out/share/backgrounds/roudix/roudix-${w.id}.png

    # KDE
    d=$out/share/wallpapers/Roudix${w.name}
    mkdir -p $d/contents/images
    cp ${img w} $d/contents/images/2560x1440.png
    convert ${img w} -resize 400x225 $d/contents/screenshot.png
    cp ${meta w} $d/metadata.json
  '';
in
stdenvNoCC.mkDerivation {
  pname = "roudix-wallpapers";
  version = "1.0";

  dontUnpack = true;
  nativeBuildInputs = [ imagemagick ];

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/backgrounds/roudix $out/share/gnome-background-properties
    ${lib.concatMapStrings install list}
    cp ${xml} $out/share/gnome-background-properties/roudix-wallpapers.xml
    runHook postInstall
  '';

  meta = {
    description = "Extra Roudix wallpapers (GNOME picker and KDE)";
    license = lib.licenses.agpl3Plus;
    platforms = lib.platforms.linux;
  };
}
