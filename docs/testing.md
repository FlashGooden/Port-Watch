# Testing PortWatch

The two examples show how a unit test and an integration test can read the
same synthetic fixture. They verify the test setup only. PortWatch has no
socket collector or parser yet.

## Run the examples

Follow the [offline setup](../README.md#offline-setup) and run these commands
from the repository root.

### Full suite

```sh
cargo test --offline --workspace
```

Look for both test names followed by `ok`. Cargo reports the library and
integration test results separately. Each currently reports one passing test.
The separate doc-test section can have zero tests.

### Unit test only

```sh
cargo test --offline --lib shared_fixture_loads_in_unit_tests
```

The name filter matches `tests::shared_fixture_loads_in_unit_tests`. Check
that one test ran. Cargo can exit successfully if a typo matches nothing.

### Integration test target

```sh
cargo test --offline --test testing_foundation
```

This selects [tests/testing_foundation.rs](../tests/testing_foundation.rs).
Its only test is `shared_fixture_loads_in_integration_tests`.

## Where to put a test

- **Unit tests** go in a `#[cfg(test)]` module beside the code they exercise.
  See [src/lib.rs](../src/lib.rs) for a test that embeds the fixture directly.
- **Integration tests** go in top-level `.rs` files under `tests/`. Cargo
  compiles each file as a separate crate. Use these for behavior visible
  through the public API as it becomes available.
- **Shared integration helpers** go in [tests/support/mod.rs](../tests/support/mod.rs).
  Add `mod support;` to each integration test file that needs them. Keeping
  the module in a subdirectory avoids creating an empty test target.
- **Fixtures** go under [tests/fixtures/](../tests/fixtures/). Give each file
  a name that describes its scenario.

For changes to product behavior, follow the
[test review workflow](../AGENTS.md#implement-and-test).

## Keep fixtures independent of the host

Write small, synthetic process and socket records by hand. Supply them where
the code would normally receive data from the operating system. Never capture
real output, run `lsof`, inspect processes or open sockets in these tests.
Use fixed inputs so time, environment, privileges and test order cannot
change the result.

The [shared port example](../tests/fixtures/shared_port.txt) pairs
`127.0.0.1:3000` with PID 41 and `[::1]:3000` with PID 72. Both tests use
`include_str!` to embed the text at compile time. The path is relative to
the Rust file containing the macro.

Both tests sort whole lines before comparing them. Reordering the lines
preserves ownership. Swapping just the PIDs keeps the same port and owner
count but changes both associations, so both tests fail. A missing, repeated
or extra record also fails the comparison.

The text is illustrative. [Issue #6](https://github.com/FlashGooden/Port-Watch/issues/6)
will define the fixture format for the `lsof` parser.

## Planned smoke checks

- **CLI** — In the first PR that ships an executable, add a test that runs
  the built binary with synthetic input and checks its output and exit status.
- **MCP** — In the first PR that ships the local server, add a test that
  starts it with synthetic data, sends one request, checks the response
  and verifies that the server shuts down cleanly.
