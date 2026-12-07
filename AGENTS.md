# AGENTS.md — objective-oriented-planning

Monorepo for an objective-oriented planning system. Product decisions and phase
scope live in `docs/PLAN.md`; the as-built architecture lives in
`docs/architecture.md`; phase execution status lives in each
`docs/phase-<n>/_brief.md`. The documentation index is `docs/README.md`. Update
the authoritative document rather than duplicating its status or rules here.

## Stack & Layout

- **Stack:** Angular 22 (Nx, Vitest, Playwright), .NET 10 Azure Functions BFF and domain/data projects, Python 3.11 skeleton API, Bicep IaC, cost-control shell scripts. See `docs/architecture.md` for the as-built layout.
- **Azure:** Cosmos DB serverless, Container Apps (scale-to-zero), App Configuration (free), ACR Basic, Key Vault Standard, Log Analytics.
- **Paths:** `apps/` (Angular), `backends/`, `bffs/`, `libs/` (shared), `api/` (Python), `infra/` (Bicep), `scripts/` (deploy/teardown), `docs/`, `.github/workflows/`.

## Commands

- **Install:** `pnpm install` (JS) | `cd api && pip install -r requirements.txt` (Python)
- **JS/Nx:** `npm run build` | `npm run test` | `npm run lint` | `npm run typecheck` | `npm run check:docs`
- **Python (run from `api/`):** `pytest -q` (single: `pytest tests/test_rollup.py::test_unassigned_child -q`)
- **Infra & Scripts:** `./scripts/validate-bicep.sh` | `bash -n scripts/*.sh` | `shellcheck --severity=warning scripts/*.sh` | `./scripts/check-logging.sh`

## Active Phase Workflow

**Current Phase:** The first phase in the `docs/PLAN.md` roadmap without a
completed `docs/phase-<n>/_brief.md`. The brief is the execution checklist and
status source; never modify `docs/PLAN.md` to track task status.

1. **Initialize Checklist:** Before starting a phase, create `docs/phase-<n>/_brief.md` (if missing) containing a `- [ ]` checklist of all elements to be completed for that phase.
2. **Scope Lock:** Only implement tasks listed in `docs/phase-<n>/_brief.md` for the active phase. Do not scaffold or refactor future phases.
3. **Execute & Verify:** Complete one task at a time. Run relevant tests/linters after each change and fix failures before continuing.
4. **Update State:** Mark completed elements `[x]` in `docs/phase-<n>/_brief.md` as you finish them.
5. **Phase Gate:** Once all items in `docs/phase-<n>/_brief.md` are `[x]` and all pre-PR checks pass, stop and summarize changes—never auto-advance to the next phase.

## Guardrails & Gotchas

- **Domain Invariants:** Preserve all rules in `docs/PLAN.md` (1 plan = 1 objective, relationship weights, rollup formula, `_etag` optimistic concurrency, `owner`/`helper`/`observer` roles).
- **Formatting & Hooks:** Configured in `pyproject.toml` (Ruff), `.prettierrc.json`, `.editorconfig`, and `pre-commit` (`pre-commit install`).
- **Bicep:** Never add `revisionMode` to Container Apps (rejected by the Bicep type-checker).
- **Python Tests:** Always run from `api/` (tests insert `api/` onto `sys.path`).
- **Pre-PR Verification:** Must pass `pytest`, `./scripts/validate-bicep.sh`, `bash -n`, `shellcheck`, `./scripts/check-logging.sh`, and `pre-commit`.

## Git & Safety Boundaries

- **Branching:** One phase per branch (`phase-<n>-<brief-summary>`) via PR into `main`; never push directly to `main`.
- **Commits:** Conventional style (`feat: ...`, `docs:`, `fix:`, `refactor:`, `build(deps):`), include `Phase N` in commit body.
- **Do Not Touch:** `pnpm-lock.yaml`, `build/`, `dist/`, `.pytest_cache/`, `.ruff_cache/`.
- **Infra & Secrets:** Never commit secrets (use git-ignored `.env`). Use OIDC only (`azure/login` + `id-token: write`). Do not delete or disable `.github/workflows/teardown.yml`.
