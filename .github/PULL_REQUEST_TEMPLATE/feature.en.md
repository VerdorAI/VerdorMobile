[简体中文](./feature.md) · **English**

> **PR Collaboration Policy**: External Pull Requests are declined at the current stage; once PRs open, **unsolicited external Feature PRs are still not accepted** (propose via a Feature Issue for review first). This template is intended for core-approved feature branches (see [CONTRIBUTING.en.md](../../CONTRIBUTING.en.md)).

<!-- PR title format: feat(<module>): <concise summary>; never include emojis in title or body -->

| Field | Details |
| ---- | ---- |
| Release Type | Feature (feature) |
| Scope | <!-- Affected core modules, components, or interfaces --> |
| Compatibility | <!-- Backward-compatible / Breaking change (BREAKING CHANGE details) --> |
| Rollout Impact | <!-- Code merge only / Smooth rollout / Requires downtime or migration --> |
| Summary | <!-- 1-2 sentences summarizing the delivered capability and value --> |

## Why This Change

<!-- Explain the current gap, approved Issue decision context, core benefits, and explicit trade-offs (e.g. transitional paths or new prerequisites) -->

## What Changed

- <!-- Group delivered capabilities, contract changes, and key boundaries by module/responsibility rather than a raw file list -->

## Verification & Boundaries

- Automated & local checks: `make check-boundaries && make analyze && make test` (<!-- add actual pass evidence or integration assertions -->)
- Deployment & dependencies: <!-- New env vars, lockfile/dependency updates, or migration prerequisites; do not conflate merged code with deployed environments -->
- Focus areas for reviewers (optional): <!-- 1-2 key contract boundaries, state transitions, or merge-order checks -->

## References

- Related plan: part of #<!-- Plan Issue number; use VerdorAI/<repo>#number for cross-repo links, or remove if N/A -->
- Related issue: Closes #<!-- Approved Feature Issue number; use VerdorAI/<repo>#number for cross-repo links -->
- Review & decision context: <!-- Link to the approved public Issue or discussion; changes affecting architecture boundaries, protocol contracts, new dependencies, or UX conventions involve team decisions and require core-maintainer review -->

## Pre-Submission Checklist

- [ ] Implementation, automated tests, and corresponding docs/indexes are complete (no disabled/over-mocked tests masquerading as real verification)
- [ ] Any breaking contract changes are explicitly marked `BREAKING CHANGE` with a migration path
- [ ] Passed all 7 `make check-boundaries` gates: zero `material_ui`/built-in `material`/`cupertino`, `cupertino_ui` restricted to `lib/app/` & `lib/ui/shell/`, pure-Dart `lib/domain/`, zero reverse imports in `lib/ui/`, single-point `xterm/core.dart` & `fl_chart`
- [ ] Test files satisfy anti-bloat guardrails (every test file `<= 400` lines, zero `.skip`/`.solo`, zero mock fake data); `lib/core/gen/` never hand-edited
- [ ] No local Daemon, Git CLI, embedded plugin WebView, `.wasm`, or `eval` on mobile; no unreviewed `pubspec.yaml` deps added (dependency, native-bridge, or architecture changes involve team decisions and require maintainer review)
- [ ] User-facing copy is clear and jargon-free (UX/visual convention changes involve team decisions and require review); zero emojis, secrets, or local absolute paths in PR text or commits
