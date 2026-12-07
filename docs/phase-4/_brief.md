# Phase 4 Brief — Documentation review / single source of truth

> **Status: complete.** Phase 3 (Data + core API) is complete and committed
> (PR #8). Follow the active-phase workflow in `AGENTS.md`; this checklist is
> the scope boundary and source of task status for Phase 4.

## 1. Goal

Make the documentation a reliable single source of truth so status claims cannot
drift the way they did between Phases 1–3 (stale `AGENTS.md`, stale phase-3
brief, stale phase table). Concretely:

- `PLAN.md` contains only **current + upcoming** phases at the top, plus a short
  "Completed" footnote section of one-line summaries with links.
- Completed-phase detail lives in `docs/phase-N/` and topic READMEs, never
  duplicated into `PLAN.md`.
- A `docs/README.md` index maps every topic to its authoritative doc + owner.
- A CI check (and matching local script) enforces consistency, link validity and
  (via `jscpd`) no copy-paste duplication.

Nothing user-facing ships; the deliverable is documentation hygiene + tooling.

## 2. Concepts practised

- Single source of truth per domain; doc ownership.
- Copy-paste detection with `jscpd`.
- Markdown link validation in CI.

## 3. Prerequisites

- Phases 1–3 committed (true).
- Node package tooling available to add `jscpd` and a local documentation-check
  command.

## 4. Execution checklist

Complete tasks in order, one at a time. Run relevant checks after each change
and mark each item `[x]` when it is complete.

- [x] Align the phase workflow guidance in `PLAN.md` and this brief with
      `AGENTS.md`.
- [x] **Inventory:** list every Markdown file under `docs/` and at the
      repository root; assign each an authoritative location and owner in
      `docs/README.md`.
- [x] **Move completed detail out of `PLAN.md`:** retain one-line summaries
      with links in a “Completed” section; keep completed-phase detail in
      `docs/phase-N/` and topic READMEs.
- [x] **Add topic README stubs:** create `apps/web/README.md`,
      `bffs/api-bff/README.md`, `backends/domain/README.md`,
      `backends/data/README.md`, `infra/README.md`, and `scripts/README.md`.
      Each must state its scope, owner, how to run it, and links to authoritative
      documentation without duplicating invariants.
- [x] **Reconcile `AGENTS.md`:** make its current-state guidance point to
      `PLAN.md` and avoid duplicated status claims.
- [x] **Update `docs/architecture.md`:** record the occurrence split threshold
      and other deferred architecture notes that need an authoritative home.
- [x] **Add the documentation check:** implement `scripts/check-docs.sh` for
      current-phase consistency, Markdown link validity, and `jscpd` duplication
      detection.
- [x] **Wire local and CI checks:** add the check to `.github/workflows/ci.yml`
      and provide a matching `check:docs` package script.
- [x] **Configure `jscpd`:** add `.jscpd.json` with appropriate thresholds
      (for example, minimum 50 tokens and maximum 5% duplication), scoped to
      `docs/`, top-level READMEs, and `AGENTS.md`.
- [x] **Verify the documentation checks:** `./scripts/check-docs.sh` passes;
      `pnpm check:docs` matches CI; `PLAN.md` separates completed work into linked
      summaries; and `docs/README.md` indexes every Markdown file under `docs/`.
- [x] **Pass the demo gate:** show the completed-work section in `PLAN.md`,
      the `docs/README.md` index, a passing check run, and a deliberately duplicated
      paragraph that the check rejects.

## 5. File outline (stubs, not implementations)

- `PLAN.md`, `AGENTS.md`, `docs/architecture.md`
- `docs/README.md` — index
- `apps/web/README.md`, `bffs/api-bff/README.md`, `backends/domain/README.md`,
  `backends/data/README.md`, `infra/README.md`, `scripts/README.md`
- `scripts/check-docs.sh`
- `.github/workflows/ci.yml`
- `.jscpd.json`
- `package.json` — add `jscpd` devDependency + `check:docs` script

## 6. Manual verification

Use the verification and demo-gate checklist items above as the acceptance
criteria. Run each relevant check after its corresponding change; do not defer
all verification until the end.

## 7. Demo gate

Before closing Phase 4, show the completed-work section in `PLAN.md`, the
`docs/README.md` index, a passing `check-docs.sh` run, and a deliberately
duplicated paragraph that the check rejects.

The checklist above is the complete Phase 4 task list and scope boundary.
