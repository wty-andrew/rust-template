# Bevy Template

A [Bevy](https://bevy.org) 0.20 template for desktop and web, with hot patching and Nix builds.

## Setup

With [direnv](https://direnv.net) and [rustup](https://rustup.rs), create an `.envrc` and run `direnv allow`:

```sh
use nix ./nix/shell.nix
```

Or run `nix develop`, which also provides Rust.

## Commands

| Command              | Description                            |
| -------------------- | -------------------------------------- |
| `just dev`           | Run with live code and asset reloading |
| `just build`         | Build a native release binary          |
| `just build-wasm`    | Build the web version into `web/`      |

To try the web version, run `python3 -m http.server -d web` and open <http://localhost:8000>.
It needs a browser with WebGPU, which only works over HTTPS or on `localhost`.

## Renaming the project

Change the name in:

- `Cargo.toml`
- `justfile`, in the `.wasm` path of `build-wasm`
- `web/index.html`, in the page title
