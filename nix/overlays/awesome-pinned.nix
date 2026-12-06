{ config, pkgs, options,...}:

{
  nixpkgs.overlays =
    [ 
      (final: prev: {
        awesome = prev.awesome.overrideAttrs (old: {
          src = prev.fetchFromGitHub {
            owner = "awesomeWM";
            repo = "awesome";
            # Commit hash
            # Upstream master as of 2026-12-06.
            rev = "e63e0dedf65a8db77fbc07d0ad952f770f04b719";
            hash = "sha256-XpReydbrpUikA469tEKZyklI2/jTUitbeTSs+CIEdlU=";
          };
          patches = [ ];
          # CMake 4 dropped compatibility with the source's 3.0.0 minimum.
          cmakeFlags = (old.cmakeFlags or [ ]) ++ [
            "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
          ];

          postPatch = ''
            patchShebangs tests/examples/_postprocess.lua
          '';
        });

      })
    ];
}
