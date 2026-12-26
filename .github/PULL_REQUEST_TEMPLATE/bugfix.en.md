[简体中文](./bugfix.md) · **English**

> **PR Collaboration Policy**: External Pull Requests are declined at the current stage; once PRs open after core completion, external contributions are restricted to **focused `Fix` rapid-patch PRs only** (never bundle unapproved features; see [CONTRIBUTING.en.md](../../CONTRIBUTING.en.md)).

<!-- PR title format: fix(<module>): <concise bugfix summary>; never include emojis in title or body -->

| Field | Details |
| ---- | ---- |
| Release Type | Bugfix (fixbug) |
| Scope | <!-- Modules, interfaces, or workflows affected by the bug --> |
| Compatibility | Backward-compatible |
| Rollout Impact | <!-- Hotfix / Regular merge for next release --> |
| Summary | <!-- 1-2 sentences summarizing the fixed bug and root cause --> |

## Bug & Root Cause (Why This Change)

- Symptom: <!-- Observed failure, error logs, or trigger conditions -->
- Root cause: <!-- Trace the actual root cause in code rather than applying a surface workaround -->

## Fix Implementation

- <!-- Describe the minimal fix, why it safely restores invariants, and why no unintended side effects are introduced -->

## Verification & Boundaries

- Reproduction & regression tests: `make check-boundaries && make analyze && make test` (<!-- include reproduction steps, new regression tests, and pass evidence -->)
- Impact & rollout boundary: <!-- Blast-radius assessment on neighboring modules; merging to main does not equal deployed in production -->

## References

- Related plan: part of #<!-- Plan Issue number; use VerdorAI/<repo>#number for cross-repo links, or remove if N/A -->
- Related issue: Closes #<!-- Bug Issue number; use VerdorAI/<repo>#number for cross-repo links -->
- Source reference: <!-- Related investigation notes, error source, or commit permalink -->

## Pre-Submission Checklist

- [ ] Minimal-fix discipline followed: no unrelated refactors, formatting noise, or unapproved features bundled
- [ ] Root cause fixed at the source (no symptom-level workaround) with reliable automated regression verification
- [ ] Passed all 7 `make check-boundaries` gates: zero `material_ui`/built-in `material`/`cupertino`, `cupertino_ui` restricted to `lib/app/` & `lib/ui/shell/`, pure-Dart `lib/domain/`, zero reverse imports in `lib/ui/`, single-point `xterm/core.dart` & `fl_chart`
- [ ] Test files satisfy anti-bloat guardrails (every test file `<= 400` lines, zero `.skip`/`.solo`, zero mock fake data); `lib/core/gen/` never hand-edited
- [ ] No local Daemon, Git CLI, embedded plugin WebView, `.wasm`, or `eval` on mobile; no unreviewed `pubspec.yaml` deps added (dependency, native-bridge, or architecture changes involve team decisions and require maintainer review)
- [ ] User-facing copy is clear and jargon-free (UX/visual convention changes involve team decisions and require review); zero emojis, secrets, or local absolute paths in PR text or commits
