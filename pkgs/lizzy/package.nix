# Used by Waybar's custom/media module. Not in nixpkgs :C
{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage {
  pname = "lizzy";
  version = "0.2.2";

  src = fetchFromGitHub {
    owner = "stefur";
    repo = "lizzy";
    rev = "b035c586d7349ca4fea2eac255958d6065e1b4be";
    hash = "sha256-JagsBkhXSd/qFpLV8jjraRgsOY+f0M9fWoI/ZOKnupI=";
  };

  cargoLock.lockFile = ./Cargo.lock;

  meta = {
    description = "Show MPRIS media status in Waybar";
    homepage = "https://github.com/stefur/lizzy";
    license = lib.licenses.mit;
    mainProgram = "lizzy";
  };
}
