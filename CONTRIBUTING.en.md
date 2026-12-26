# Contributing to VerdorMobile

[简体中文](./CONTRIBUTING.md) · **English**

Thank you for your interest in the **Verdor (`verdor.dev`) Mobile Tri-Platform Client (`VerdorMobile`)**!

This repository targets **iOS**, **Android**, and **HarmonyOS NEXT (`ohos`)**, following the architecture of Dual Palettes (Four States) × Desktop-Isomorphic Tri-Pane Gesture Shell × Pure `widgets.dart` Shared Renderers.

## PR & Issue Collaboration Policy (Required Reading)

1. **External PRs Are Not Accepted at This Stage**: The project is still under active core capability and tri-platform refinement; **all external Pull Requests are currently declined**. Please submit an **Issue** for bug reports, compatibility issues, or suggestions.
2. **`Fix`-Only PRs Once PRs Open**: Once the core software matures and PRs officially open, **only `Fix` PRs (bug fixes, platform compatibility patches, copy/documentation corrections)** will be accepted to enable rapid patching of existing functionality.
3. **No Direct `Feature` PRs — Submit an Issue First**: Unsolicited `Feature` PRs tend to reflect divergent individual product ideas, making the client bloated, mutually conflicting, and unmaintainable. Please propose any new feature ideas via an **Issue**; implementation will proceed only after core-team review and decision.

> The development baseline, architecture gates, and local checks below serve core development, local issue reproduction, and the baseline for future `Fix` patch PRs.

---

## Development Environment Baseline

1. **Flutter / Dart SDK Pioneer Line**:
   - Locked via `.fvmrc` to the `CPF-Flutter` HarmonyOS pioneer sync line **`3.50.0+ohos-0.0.1-pre`** (default path `~/fvm/versions/3.50.0-ohos-pre`, tracking upstream `Flutter 3.50 / Dart 3.14`);
   - If you hit a HarmonyOS engine regression during development or device testing, please file a minimal repro Issue upstream at [`CPF-Flutter/flutter_flutter`](https://gitcode.com/CPF-Flutter/flutter_flutter).
2. **HarmonyOS NEXT Toolchain**:
   - API 26 toolchains are auto-detected and injected via `Makefile` (`HOS_SDK_HOME` / `DEVECO_SDK_HOME`, probing `~/command-line-tools/sdk` or `/Applications/DevEco-Studio.app/Contents/sdk`).
3. **Dependencies & Proto Generation**:
   - Run `make pub-get` to fetch Dart / Flutter packages;
   - After modifying `proto/verdor/core/v1/*.proto` or `proto/verdor/hub/v1/*.proto`, run `make gen-proto` (requires `protoc-gen-dart`); **never hand-edit `lib/core/gen/`**.

---

## Architecture & Code Hard Gates

All changes must satisfy these hard constraints:

1. **UI Package Split & Eight-Layer Unidirectional Dependencies** (checked by `make check-boundaries`):
   - Strictly forbid `material_ui`, deprecated `package:flutter/material.dart`, and deprecated `package:flutter/cupertino.dart` across the entire repo;
   - Standalone `cupertino_ui` is **permitted only in `lib/app/` and `lib/ui/shell/`**;
   - `lib/ui/renderers/` depends solely on lightweight `package:flutter/widgets.dart`; terminal rendering imports only `package:xterm/core.dart` (forbidding `xterm.dart` / `ui.dart`); `package:fl_chart` is strictly encapsulated in `lib/ui/renderers/verdor_chart_renderer.dart`;
   - `lib/domain/` must **never** import any `package:flutter/*`, remaining pure Dart and millisecond-testable;
   - `lib/ui/` must never reverse-import `features/`, `data/`, `transport/`, or `platform/`;
   - Strictly forbid running a local `VerdorDaemon`, local Git CLI, embedded HTML plugin WebViews, `.wasm`, or `eval` on mobile.
2. **Dependency Governance Gate**:
   - Never add unreviewed packages to `pubspec.yaml` (strictly forbidding `material_ui`, `shadcn_ui`, `forui`, `getx`, `flutter_bloc`, `webview_flutter`, `dart_libp2p`). Adding or changing third-party dependencies involves core team architecture and supply-chain decisions and requires maintainer review first.
3. **Testing & Anti-Bloat Rules**:
   - Keep every test file strictly **`<= 400` lines**, with **zero `.skip` / `.solo`** and **zero fake mock business data**;
   - Follow `analysis_options.yaml` (`strict-casts`, `strict-inference`, `strict-raw-types`, and lint rules).
4. **Copy, Visual Motion & Native Compliance Baselines**:
   - User-facing copy and error messages must stay clear, jargon-free, and free of emoji functional icons;
   - Changes to dual-palette themes, spring motion, border-radius tiers, or iOS / Android / HarmonyOS native bridges and OS permissions involve core team product and architecture decisions and require maintainer review.
5. **Dartdoc Documentation Standard**:
   - Maintain clear `///` Dartdoc comments, file-level `library;` docs, and public/private section structure on exported APIs and core modules.

---

## Local Verification & Submission Workflow (Applicable Once `Fix` PRs Open / Core Baseline)

> Reminder: **External PRs are declined at the current stage** — please file an Issue to report bugs or propose new features. Once PRs open after core completion, external PRs are restricted to `Fix` patches only.

1. Fork the repository and branch from main with a focused fix branch name (e.g. `fix/...`) without bundling unapproved new features;
2. Consult [INITDEEP.md](./INITDEEP.md), the relevant sub-module `INITDEEP.md`, and [ARCHITECTURE.md](./ARCHITECTURE.md) before making changes;
3. Run the full local gate suite (append `make build-hap` for HarmonyOS builds):

```bash
make check-boundaries
make analyze
make test-unit
make test-integration
make test-widget
# Or run all gates in one command:
make test
# HarmonyOS Release HAP build verification:
make build-hap
```

4. Confirm every added or edited test file stays `<= 400` lines and no untracked local design drafts or temporary files remain;
5. Submit a `Fix` Pull Request detailing reproduction steps, root cause, verification output, and blast radius.

---

## Code of Conduct & Security

- All participants must abide by the [Code of Conduct](./CODE_OF_CONDUCT.en.md);
- Never disclose security vulnerabilities in public Issues — see [SECURITY.en.md](./SECURITY.en.md).
