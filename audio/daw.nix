{pkgs, ...}: let
  withPipewireJack = pkg:
    pkgs.symlinkJoin {
      inherit (pkg) name;
      paths = [pkg];
      nativeBuildInputs = [pkgs.makeWrapper];
      postBuild = ''
        for bin in $out/bin/*; do
          wrapProgram "$bin" --prefix LD_LIBRARY_PATH : ${pkgs.pipewire.jack}/lib
        done
      '';
    };
in {
  config = {
    home.packages = map withPipewireJack [pkgs.ardour pkgs.guitarix pkgs.qjackctl] ++ [pkgs.pavucontrol];
  };
}
