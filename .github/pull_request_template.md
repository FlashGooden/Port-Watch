## Change

Refs #… <!-- Replace with the board issue number. Keep the issue open through review. -->

- **Outcome and acceptance criteria covered** …
- **Design link, if applicable** …
- **Base branch and dependencies** …
- **Actual size including tests** +… / −… = … changed lines (estimated …)
- **Deferred work and remaining PRs** …
- **Risks, permissions, data handling and rollback** …

## Verification

**Tested commit** `…`

<!-- Record passed, failed or skipped for each check. Explain failures and skips.
For docs only, replace the Rust rows with path, command and final diff checks.
Use synthetic data and omit private telemetry. -->

| Check | Result and evidence |
| --- | --- |
| `rustc --version` | |
| `cargo --version` | |
| `cargo fmt --version` | |
| `cargo clippy --version` | |
| `cargo fmt --all --check` | |
| `cargo check --offline --workspace --all-targets` | |
| `cargo clippy --offline --workspace --all-targets -- -D warnings` | |
| `cargo test --offline --workspace` | |
| `sh scripts/test-rust-checks.sh` for formatting or lint rule changes | |
| Issue acceptance checks | |

<!-- Keep the following fields for fixes and test-first changes. -->
- **Failing test and commit** …
- **Passing test and commit** …
- **Human review of tests, if applicable** Link to approval and reviewed commit.

## Human review

- **Remaining gaps or blockers** …
- **Maintainer approval** Pending. Link the review and approved commit when available.

Keep this PR in draft while required checks are incomplete or failing.
Only a human maintainer may approve and merge. Leave auto-merge off.
