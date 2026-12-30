{ lib
, rustPlatform
, clang
, lld
, pkg-config
, removeReferencesTo
, rustToolchain
, buildInputs
, runtimeLibraryPath
}:
let
  manifest = (lib.importTOML ../Cargo.toml).package;
in
rustPlatform.buildRustPackage {
  pname = manifest.name;
  version = manifest.version;

  src = lib.cleanSource ../.;

  cargoLock.lockFile = ../Cargo.lock;

  nativeBuildInputs = [
    clang
    lld
    pkg-config
    removeReferencesTo
  ];

  inherit buildInputs;

  postInstall = ''
    cp -r assets $out/bin/
  '';

  postFixup = ''
    patchelf --add-rpath ${runtimeLibraryPath} $out/bin/${manifest.name}
    remove-references-to -t ${rustToolchain} $out/bin/${manifest.name}
  '';

  disallowedReferences = [ rustToolchain ];

  meta = {
    mainProgram = manifest.name;
  };
}
