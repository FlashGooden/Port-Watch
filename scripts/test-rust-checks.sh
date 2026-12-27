#!/bin/sh
# Run from the repository root. Keep test cases out of the real workspace.
set -eu

work=$(mktemp -d "${TMPDIR:-/tmp}/portwatch-checks.XXXXXXXX")
work=$(cd "$work" && pwd -P)
trap 'rm -rf "$work"' EXIT
cp rustfmt.toml "$work/"
cd "$work"
# Keep the fixture independent of PortWatch's workspace members and path dependencies.
cat >Cargo.toml <<'TOML'
[package]
name = "portwatch-checks"
version = "0.0.0"
edition = "2024"
rust-version = "1.85"
publish = false

[workspace]
TOML
mkdir src

lint_fixture() {
    cargo clippy --offline --workspace --all-targets -- -D warnings
}

expect_rejection() {
    diagnostic=$1
    shift
    cp src/lib.rs before.rs
    if "$@" >output 2>&1; then
        echo "Expected $* to fail" >&2
        exit 1
    fi
    cmp before.rs src/lib.rs
    if ! grep -Eq "$diagnostic" output; then
        cat output >&2
        echo "Expected a diagnostic matching $diagnostic" >&2
        exit 1
    fi
}

echo "Checking that rustfmt reports a diff without rewriting the file"
echo 'pub fn empty(bytes:&[u8])->bool{bytes.is_empty()}' >src/lib.rs
expect_rejection 'Diff in .*lib.rs' cargo fmt --all --check

echo "Checking formatted, warning-free Rust"
cat >before.rs <<'RUST'
pub fn empty(bytes: &[u8]) -> bool {
    bytes.is_empty()
}
RUST
cp before.rs src/lib.rs
cargo fmt --all --check
cmp before.rs src/lib.rs
lint_fixture
cmp before.rs src/lib.rs

echo "Checking that a Clippy warning fails the lint command"
sed 's/bytes\.is_empty()/bytes.len() == 0/' before.rs >src/lib.rs
expect_rejection 'clippy::len[-_]zero' lint_fixture
