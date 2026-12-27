# Working on PortWatch

## Start here

Read [README.md](README.md), [Cargo.toml](Cargo.toml), and the files relevant
to the task. Run `git status --short --branch` and inspect existing changes,
including untracked files. Preserve unrelated work.

The Cargo workspace contains one dependency-free library, `portwatch`, using
Rust 2024 with a minimum Rust version of 1.85. [src/lib.rs](src/lib.rs) is
empty apart from crate documentation. The macOS monitor, CLI, local MCP server,
and native UI are planned. There is no executable to start or server to register.

## Before implementing a feature

1. **Confirm the feature is on the [PortWatch project board](https://github.com/users/FlashGooden/projects/3/views/1).** Find its issue
   in `FlashGooden/Port-Watch` and verify board membership. If missing, propose
   a title, scope, and observable acceptance criteria. Create or add the issue
   when authorized. If board access or authorization is missing, report the
   blocker and pause implementation until the feature is on the board.
2. Record the plan in the issue or a linked design. Prefer one focused pull
   request (PR). For each PR, state the outcome, base, dependencies, estimated
   additions plus deletions including tests, verification steps, and deferred
   scope. Call out decisions affecting permissions or sensitive data.
3. Aim for 600 or fewer changed lines per PR. Split work over 800 lines into
   independently testable changes and get the sequence reviewed before coding.
   Keep each change safe to merge with its tests. Start independent PRs from
   `main`. For dependent work, start from updated `main` after the prerequisite
   merges.

## Implement and test

- Choose the simplest change that meets the acceptance criteria. Keep unrelated
  refactors separate.
- Add or update tests for each behavior change. Test observable outcomes,
  including relevant edge cases, errors, and permission boundaries. For fixes,
  reproduce the bug with a failing regression test first.
- Use Rust unit tests for isolated logic and integration tests for public
  behavior across components. Keep tests deterministic and offline. Use
  synthetic process and socket data so tests never depend on the host's
  open ports or expose real telemetry.
- Use concise rustdoc for public contracts, errors, and side effects. Explain
  non-obvious decisions, constraints, and tradeoffs near the affected code.
  Keep comments current and update the README when setup or structure changes.

## Verify offline

For every code change, run these checks from the repository root using the
existing toolchain. Follow the
[formatting and lint policy](README.md#formatting-and-lint-policy).

```sh
rustc --version
cargo --version
cargo fmt --version
cargo clippy --version
cargo fmt --all --check
cargo check --offline --workspace --all-targets
cargo clippy --offline --workspace --all-targets -- -D warnings
cargo test --offline --workspace
```

When changing formatting or lint rules, also run `sh scripts/test-rust-checks.sh`.
Keep automatic fixes out of verification commands.

The empty scaffold has zero tests. A successful test run at this stage only
verifies the harness. Keep the generated `Cargo.lock` under version control.
For documentation-only edits, verify paths, commands, and the final diff.
Report missing tools or dependencies without installing them. Record each
check as passed, failed, or skipped with a reason.

## Hand off for human review

Compare the actual diff with the planned scope and estimate before publishing.
If scope grows or the diff would exceed 800 lines, pause and get a revised
split reviewed. Never weaken tests or drop acceptance criteria to fit.

Link the board issue in the PR. Include the tested revision, actual change
size, verification results, and remaining gaps. Keep the PR in draft while
required checks are incomplete or failing. A human maintainer must review,
approve, and merge the change. Agents must never self-approve or merge.
