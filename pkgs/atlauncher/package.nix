{
  lib,
  stdenvNoCC,
  fetchurl,
  makeWrapper,
  jre
}:

stdenvNoCC.mkDerivation {
  pname = "atlauncher";
  version = "3.4.43.0";

  src = fetchurl {
    url = "https://atlauncher.com/download/jar";
    hash = "sha256-GbnY2qI2dbKwWPd3uO5opBR40nmn4svMAViA7KKUn+A=";
  };

  nativeBuildInputs = [ makeWrapper ];

  dontUnpack = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/atlauncher

    cp $src $out/share/atlauncher/ATLauncher.jar

    makeWrapper ${jre}/bin/java $out/bin/atlauncher \
      --add-flags "-jar $out/share/atlauncher/ATLauncher.jar"

    runHook postInstall
  '';

  meta = {
    description = "ATLauncher Minecraft launcher";
    homepage = "https://atlauncher.com/";
    license = lib.licenses.unfree;
    platforms = lib.platforms.linux;
    mainProgram = "atlauncher";
  };
}
