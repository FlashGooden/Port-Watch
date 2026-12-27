## Change

Refs #… <!-- Replace with the board issue number. Keep the issue open through review. -->

- **Outcome and acceptance criteria covered** …
- **Design link, if applicable** …
- **Base branch and dependencies** …
- **Actual size including tests** +… / −… = … changed lines (estimated …)
- **Deferred work and remaining PRs** …
- **Risks, permissions, data handling and rollback** …

## Verification

**Tested head commit and environment** `…` on …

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
| Issue acceptance checks | Link the verification table or docs checklist and flag gaps. |

<!-- Keep these fields for behavior changes. Wait for approval before product code.
Reopen review if assertions change or tests or behavior change materially. -->
- **Test-only draft** Base commit, test commit and a broken example the assertions could miss.
- **RED** Named test, command and observed failure, or why RED is unavailable.
- **Human review of tests** Link to explicit approval of the exact test commit.
- **GREEN** Named passing checks on the current head and supporting results.

## Human review

- **Remaining gaps or blockers** …
- **Maintainer approval** Pending. Link the review and approved commit when available.

Keep this PR in draft while required checks are incomplete or failing.
Only a human maintainer may approve and merge. Leave auto-merge off.

<!-- After delivery, rejection or regression, record lessons here or in the issue.
Link existing follow-ups and state how to verify any proposed action. -->
