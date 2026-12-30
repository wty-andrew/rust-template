[private]
default:
  @just --list --unsorted

dev:
  @BEVY_ASSET_ROOT="." dx serve --hot-patch --features dev

lint:
  @cargo clippy

fmt:
  @cargo fmt

check:
  @cargo check

build:
  @cargo build --release

build-wasm:
  @cargo build --profile wasm-release --target wasm32-unknown-unknown
  @wasm-bindgen \
    --out-name main \
    --out-dir web \
    --target web \
    target/wasm32-unknown-unknown/wasm-release/bevy_template.wasm
  @wasm-opt -Os -o web/main_bg.wasm web/main_bg.wasm

test:
  @cargo test

clean:
  @cargo clean
