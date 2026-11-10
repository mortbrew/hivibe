#!/usr/bin/env bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive
sudo apt-get update
sudo apt-get install -y --no-install-recommends pkg-config libmpv-dev ca-certificates curl build-essential

if ! command -v rustup >/dev/null 2>&1 && [[ ! -x "$HOME/.cargo/bin/rustup" ]]; then
  curl --proto '=https' --tlsv1.2 -fsSL https://sh.rustup.rs \
    | sh -s -- -y --default-toolchain stable --profile minimal --component rustfmt,clippy
fi

# rustup writes PATH into ~/.bashrc, which login non-interactive shells skip.
# Symlink the toolchain onto the default PATH.
cargo_bin="${CARGO_HOME:-$HOME/.cargo}/bin"
sudo ln -sfn "$cargo_bin/rustup" /usr/local/bin/rustup
sudo ln -sfn "$cargo_bin/cargo" /usr/local/bin/cargo
sudo ln -sfn "$cargo_bin/rustc" /usr/local/bin/rustc
sudo ln -sfn "$cargo_bin/rustfmt" /usr/local/bin/rustfmt
sudo ln -sfn "$cargo_bin/cargo-fmt" /usr/local/bin/cargo-fmt
sudo ln -sfn "$cargo_bin/cargo-clippy" /usr/local/bin/cargo-clippy

rustup component add rustfmt clippy
rustc --version
cargo --version
pkg-config --exists mpv || pkg-config --exists libmpv
