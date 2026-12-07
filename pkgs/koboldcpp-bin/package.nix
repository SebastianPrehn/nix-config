{
  lib,
  fetchurl,
  runCommand,
  buildFHSEnv,
  libxcb,
}:
let
  version = "1.126.2";
  src = fetchurl {
    url = "https://github.com/LostRuins/koboldcpp/releases/download/v${version}/koboldcpp-linux-x64";
    hash = "sha256:13c5fc9bb3b389a1b6faf390a08c8c6eb7447e161b02b00161919dbfebdd654d";
  };
  exe = runCommand "koboldcpp-${version}-exe" { } ''
    install -Dm755 ${src} $out/bin/koboldcpp
  '';
in
buildFHSEnv {
  pname = "koboldcpp";
  inherit version;
  targetPkgs = _: [ libxcb ];
  profile = ''
    export LD_LIBRARY_PATH=/run/opengl-driver/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
  '';
  runScript = "${exe}/bin/koboldcpp";
  meta = {
    description = "KoboldCpp (upstream prebuilt CUDA binary)";
    homepage = "https://github.com/LostRuins/koboldcpp";
    license = lib.licenses.agpl3Only;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = "koboldcpp";
    platforms = [ "x86_64-linux" ];
  };
}
