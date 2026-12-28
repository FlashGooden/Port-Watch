# Working on PortWatch

## Start here

Read [README.md](README.md), [Cargo.toml](Cargo.toml), and the files relevant
to the task. Run `git status --short --branch` and inspect existing changes,
including untracked files. Preserve unrelated work.

The Cargo workspace contains one dependency-free library, `portwatch`, using
Rust 2024 with a minimum Rust version of 1.85. [src/lib.rs](src/lib.rs)
contains crate documentation and an example unit test. The macOS monitor,
CLI, local MCP server and native UI are planned. There is no executable to
start or server to register.

## Before implementing a feature

If a named skill is unavailable, follow its steps below by hand. No installation
is required. Reuse prior decisions and findings. Keep architecture, impact,
direct proof, root causes and structural fixes with Pstack. Use Ponytail for
simplicity and complexity review. Skills cannot grant approval.

1. **Confirm the feature is on the [PortWatch project board](https://github.com/users/FlashGooden/projects/3/views/1).** Find its issue
   in `FlashGooden/Port-Watch` and verify board membership. If missing, propose
   a title, scope, and observable acceptance criteria. Create or add the issue
   when authorized. If board access or authorization is missing, report the
   blocker and pause implementation until the feature is on the board.
2. **Before plan approval, use `challenge-the-feature`.** Reuse settled Grilling
   decisions and return unresolved product choices to Grilling or the maintainer.
   In the issue or linked design, state who needs what outcome and what happens
   today. Rank up to three assumptions and give evidence or a counterexample
   for each. Recommend whether to proceed, narrow, reframe or defer, and why.
   Keep proposed checks separate from approved scope.
3. Record the plan in the issue or a linked design. Prefer one focused pull
   request (PR). For each PR, state the outcome, base, dependencies, estimated
   additions plus deletions including tests, verification steps, and deferred
   scope. Call out decisions affecting permissions or sensitive data. For
   significant decisions, link the architecture decision record under
   `docs/adr/` when available ([#14](https://github.com/FlashGooden/Port-Watch/issues/14)).
4. **Plan checks with `verify-the-feature`.** Keep Given/When/Then scenarios
   in the [feature issue](.github/ISSUE_TEMPLATE/feature.md). For each delivery
   slice, use its Verification table or link to one in the design. Map each
   criterion to an observable result, a named test or manual check, the failure
   it catches, evidence, revision and status. Start with planned checks and
   update the same rows at test review and handoff.
5. Aim for 600 or fewer changed lines per PR. Split work over 800 lines into
   independently testable changes and get the sequence reviewed before coding.
   Keep each change safe to merge with its tests. Start independent PRs from
   `main`. For dependent work, start from updated `main` after the prerequisite
   merges.

## Implement and test

For behavior changes, use `verify-the-feature` on a test-only draft PR.
Challenge an assertion with a broken result that could still pass. Record
the counterexample and the observation that would catch it.

> **Shared ports ([#6](https://github.com/FlashGooden/Port-Watch/issues/6)).**
> A port alone cannot identify an owner. Given synthetic TCP listeners
> `127.0.0.1:3000` (PID 41) and `[::1]:3000` (PID 72), when the parser reads
> both records, then each socket must retain its original PID. The planned
> test `shared_port_keeps_owners` asserts both exact endpoint/PID pairs.
> Swapping the PIDs preserves the count and the set of owners. Checking
> either alone leaves ownership unverified.

Record the base and test commits, command and actual failure in the draft.
RED requires the named test to run against the base and fail for the expected
reason. Dependency or setup errors and runs with zero tests establish neither
RED nor correct behavior. If a characterization test already passes, record
that result. Never manufacture RED.

If the API does not exist yet, the test-only draft may add the smallest
signatures and types needed to compile, returning an empty or placeholder
result with no behavior. Record RED against that commit, and include the stub
in the test review.

**Wait for a human maintainer to explicitly approve the exact test commit
before writing product code.** Link the approval in the draft. Reopen review
for any changed assertion or material change to tests or approved behavior.
Wait for approval of the revised tests before continuing.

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

Confirm that the example unit and integration tests both run and pass.
They verify the test setup only. See the [testing guide](docs/testing.md)
for test locations, fixture conventions and commands to run each example.
Keep the generated `Cargo.lock` under version control.
For documentation-only edits, use a checklist to verify paths, commands and
the final diff. Explain why behavior tests do not apply.
Report missing tools or dependencies without installing them. Record each
check as passed, failed, or skipped with a reason.

At final review, use `verify-the-feature` to attach GREEN evidence to the
mapping. Record the current PR head, environment, commands and named results.
Mark a criterion verified only when its check ran and directly demonstrated
the outcome on that revision. Mark missing, stale, skipped or indirect evidence
unverified and explain the gap. A passing build alone cannot verify behavior.

## Hand off for human review

Compare the actual diff with the planned scope and estimate before publishing.
If scope grows or the diff would exceed 800 lines, pause and get a revised
split reviewed. Never weaken tests or drop acceptance criteria to fit.

Link the board issue and its verification table or documentation checklist
in the [PR](.github/pull_request_template.md).
Include the tested revision, actual change size, verification results and gaps.
Keep the PR in draft while required checks are incomplete or failing. Test
approval and passing checks do not replace final human review. A human
maintainer must review, approve and merge. Agents must never self-approve or merge.

**After delivery, rejection or regression, use `learn-from-the-feature`.**
In the existing issue or PR, reuse the evidence to compare expected and actual
behavior and record where the problem was caught. Group repeated reports of
one incident. Check which safeguards ran on that revision and whether they
could detect the failure. Link existing prevention work first. Record why no
change is needed or propose up to three justified actions, each with a closure
check. Do not automatically create tickets or change policy.

In the shared-port example, expected RED means the test caught the swapped
PIDs during development. The same swap in a released parser is an escaped
defect. If a fix is already tracked, link it and verify that the test rejects
the swap and accepts the correct pairs. Use synthetic fixtures only. Never
share captured bytes.
