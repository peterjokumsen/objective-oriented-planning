# Documentation index

This index records the authoritative location and owner for each repository-level
document under `docs/` and each Markdown file at the repository root. Topic
READMEs are indexed separately below. Keep this inventory in sync when adding,
moving, or removing documentation.

## Ownership and staleness rules

- Product decisions and invariants are changed in `docs/PLAN.md` first. Do not
  copy them into operational guidance or topic READMEs.
- The as-built state is updated in `docs/architecture.md` when infrastructure
  or application architecture changes; it must not be used to track phase
  completion.
- Each phase brief owns its checklist, acceptance criteria, and completion
  status. The roadmap in `docs/PLAN.md` lists only current/upcoming scope and
  one-line links for completed phases.
- Add or update the index whenever a Markdown file under `docs/` or at the
  repository root is added, moved, or removed. `scripts/check-docs.sh` enforces
  inventory coverage, phase consistency, local links, and duplication in CI.
- Topic READMEs own local run instructions and area-specific entry points; link
  to the authoritative plan/architecture instead of copying their invariants.

| Document                                        | Authority / scope                                                              | Owner                  |
| ----------------------------------------------- | ------------------------------------------------------------------------------ | ---------------------- |
| [`AGENTS.md`](../AGENTS.md)                     | Repository workflow and safety rules; points to product and as-built sources   | Repository maintainers |
| [`README.md`](../README.md)                     | Public project overview and entry point; defers phase status to `docs/PLAN.md` | Repository maintainers |
| [`docs/CI_TEARDOWN.md`](CI_TEARDOWN.md)         | One-time Azure and GitHub setup for the teardown workflow                      | Platform maintainers   |
| [`docs/INITIAL_IDEA.md`](INITIAL_IDEA.md)       | Original product intent; context, not a specification                          | Product owner          |
| [`docs/PLAN.md`](PLAN.md)                       | Product decisions, domain invariants, phase scope, and verification criteria   | Product owner          |
| [`docs/README.md`](README.md)                   | Documentation ownership and inventory                                          | Repository maintainers |
| [`docs/architecture.md`](architecture.md)       | As-built architecture and deferred infrastructure decisions                    | Platform maintainers   |
| [`docs/phase-1/_brief.md`](phase-1/_brief.md)   | Phase 1 scope, execution record, and review gate                               | Phase 1 owner          |
| [`docs/phase-1/step-1.md`](phase-1/step-1.md)   | Phase 1, step 1: repository scaffold                                           | Phase 1 owner          |
| [`docs/phase-1/step-2.md`](phase-1/step-2.md)   | Phase 1, step 2: Bicep resource modules                                        | Phase 1 owner          |
| [`docs/phase-1/step-3.md`](phase-1/step-3.md)   | Phase 1, step 3: shared resources                                              | Phase 1 owner          |
| [`docs/phase-1/step-4.md`](phase-1/step-4.md)   | Phase 1, step 4: environment resources                                         | Phase 1 owner          |
| [`docs/phase-1/step-5.md`](phase-1/step-5.md)   | Phase 1, step 5: skeleton API                                                  | Phase 1 owner          |
| [`docs/phase-1/step-6.md`](phase-1/step-6.md)   | Phase 1, step 6: common deployment helpers                                     | Phase 1 owner          |
| [`docs/phase-1/step-7.md`](phase-1/step-7.md)   | Phase 1, step 7: shared deployment                                             | Phase 1 owner          |
| [`docs/phase-1/step-8.md`](phase-1/step-8.md)   | Phase 1, step 8: environment deployment                                        | Phase 1 owner          |
| [`docs/phase-1/step-8a.md`](phase-1/step-8a.md) | Phase 1, step 8a: combined deploy and state check                              | Phase 1 owner          |
| [`docs/phase-1/step-9.md`](phase-1/step-9.md)   | Phase 1, step 9: teardown                                                      | Phase 1 owner          |
| [`docs/phase-1/step-10.md`](phase-1/step-10.md) | Phase 1, step 10: nightly teardown workflow                                    | Phase 1 owner          |
| [`docs/phase-1/step-11.md`](phase-1/step-11.md) | Phase 1, step 11: architecture record and verification                         | Phase 1 owner          |
| [`docs/phase-3/_brief.md`](phase-3/_brief.md)   | Phase 3 scope and completion record: data and core API                         | Phase 3 owner          |
| [`docs/phase-4/_brief.md`](phase-4/_brief.md)   | Phase 4 scope, documentation acceptance criteria, and completion record        | Phase 4 owner          |

## Topic READMEs

These are local entry points for their areas; product and architecture rules
remain authoritative in the documents above.

| Topic README                                                | Scope owner          |
| ----------------------------------------------------------- | -------------------- |
| [`apps/web/README.md`](../apps/web/README.md)               | Web maintainers      |
| [`bffs/api-bff/README.md`](../bffs/api-bff/README.md)       | API maintainers      |
| [`backends/domain/README.md`](../backends/domain/README.md) | Domain maintainers   |
| [`backends/data/README.md`](../backends/data/README.md)     | Data maintainers     |
| [`infra/README.md`](../infra/README.md)                     | Platform maintainers |
| [`scripts/README.md`](../scripts/README.md)                 | Platform maintainers |
