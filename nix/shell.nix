{
  pkgs ? import <nixpkgs> { },
}:

with pkgs;

mkShell rec {
  nativeBuildInputs = [
    binaryen
    clang
    dioxus-cli
    lld
    pkg-config
    wasm-bindgen-cli_0_2_130
  ];

  buildInputs = [
    alsa-lib-with-plugins
    libx11
    libxcursor
    libxi
    libxkbcommon
    libxrandr
    udev
    vulkan-loader
    wayland
  ];

  LD_LIBRARY_PATH = lib.makeLibraryPath buildInputs;
}
