{
  lib,
  rustPlatform,
  binaryen,
  clang,
  lld,
  removeReferencesTo,
  wasm-bindgen-cli_0_2_130,
  rustToolchain,
}:
let
  manifest = (lib.importTOML ../Cargo.toml).package;
  target = "wasm32-unknown-unknown";
  profile = "wasm-release";
in
rustPlatform.buildRustPackage {
  pname = "${manifest.name}-wasm";
  version = manifest.version;

  src = lib.cleanSource ../.;

  cargoLock.lockFile = ../Cargo.lock;

  nativeBuildInputs = [
    binaryen
    clang
    lld
    removeReferencesTo
    wasm-bindgen-cli_0_2_130
  ];

  doCheck = false;

  buildPhase = ''
    runHook preBuild

    cargo build --offline --profile ${profile} --target ${target}
    wasm-bindgen \
      --out-name main \
      --out-dir dist \
      --target web \
      target/${target}/${profile}/${manifest.name}.wasm
    wasm-opt -Os -o dist/main_bg.wasm dist/main_bg.wasm

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir $out
    cp -r dist/. web/index.html assets $out/

    runHook postInstall
  '';

  postFixup = ''
    remove-references-to -t ${rustToolchain} $out/main_bg.wasm
  '';

  disallowedReferences = [ rustToolchain ];
}
