{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { nixpkgs, ... }: {
    devShells.x86_64-linux.default =
      with nixpkgs.legacyPackages.x86_64-linux;
      mkShell {
        packages = [
          python314
          uv
          noto-fonts
        ];

        FONTCONFIG_FILE = "${makeFontsConf { fontDirectories = [ noto-fonts ]; }}";
        LD_LIBRARY_PATH = lib.makeLibraryPath [
          cairo
          fontconfig
          freetype
          gdk-pixbuf
          glib
          harfbuzz
          libffi
          pango
        ];
      };
  };
}
