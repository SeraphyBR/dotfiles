# Restores vinceliuice/vimix-gtk-themes (removed from nixpkgs 26.11 with GTK2/murrine)
# with GTK3 and GTK4 support compiled via sassc.
{ ... }:

{
  nixpkgs.overlays = [
    (final: prev: {
      vimix-gtk-themes = prev.stdenvNoCC.mkDerivation {
        pname = "vimix-gtk-themes";
        version = "unstable-c11aca8";

        src = prev.fetchFromGitHub {
          owner = "vinceliuice";
          repo = "vimix-gtk-themes";
          rev = "c11aca86854dcf9e33892c59aef4f296d985bb60";
          hash = "sha256-usJ+IDGNuIxTuz160O3dTvrQ0BK/yYmF/IjZYm2NVuc=";
        };

        nativeBuildInputs = [ prev.sassc ];

        dontBuild = true;

        installPhase = ''
          runHook preInstall

          export HOME="$TMPDIR"
          mkdir -p "$out/share/themes"
          patchShebangs install.sh
          ./install.sh -d "$out/share/themes" -n vimix -t beryl -c dark -s compact

          runHook postInstall
        '';
      };
    })
  ];
}
