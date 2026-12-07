# Architecture — as built

Product decisions and domain invariants are authoritative in
[`PLAN.md`](PLAN.md). This is the as-built view of the foundation, application
stack, and data layer through Phase 3, plus the infrastructure decisions
deliberately deferred here. Phase status belongs to the individual phase briefs.

## Resource topology

### `rg-oop-shared` — shared across environments

Created once by [`scripts/deploy-shared.sh`](../scripts/deploy-shared.sh),
referenced as `existing` by every environment deployment.

| Resource       | Name           | SKU     | Why shared                                                                                                           |
| -------------- | -------------- | ------- | -------------------------------------------------------------------------------------------------------------------- |
| Container Reg. | `acroop`       | `Basic` | One registry serves every environment; rebuilding it means re-pushing every image                                    |
| App Config     | `appconfigoop` | `free`  | One store, keys namespaced `dev.*` / `prod.*`; one store rather than one per group is what makes it free-tier-viable |

Kept by `teardown.sh` unless `--shared` is passed. It is the only always-on cost.

### `rg-oop-<env>` — one per environment

Created by [`scripts/deploy.sh`](../scripts/deploy.sh). **`az group delete` on
this group is the entire teardown** — everything below is in it by construction.

| Resource           | Name                    | Notes                                                                                                            |
| ------------------ | ----------------------- | ---------------------------------------------------------------------------------------------------------------- |
| Managed identity   | `identity-oop-<env>`    | User-assigned, attached to the container app                                                                     |
| Log Analytics      | `log-oop-<env>`         | `PerGB2018`, ingest-billed, ~$0 while idle                                                                       |
| Key Vault          | `kv-oop-<env>`          | Standard, RBAC on, soft delete on; purge protection **off** outside prod so `teardown.sh --purge-vault` can work |
| Container Apps env | `managed-env-oop-<env>` | Log Analytics wired in from day one                                                                              |
| Container App      | `ca-oop-<env>`          | Consumption, `minReplicas: 0`, ingress on 8000                                                                   |

## Identities and grants

| Identity             | Scope         | Grant                  | Why                                                                                                                                                             |
| -------------------- | ------------- | ---------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `identity-oop-<env>` | env RG        | Key Vault Secrets User | Reads secrets injected as env vars. None exist yet; the grant lands with the first one                                                                          |
| `identity-oop-<env>` | **shared RG** | `AcrPull`              | The registry lives in the shared group, so the assignment is scoped there. Deployed **before** `platform`, or the first revision stalls on an unauthorised pull |

The container app pulls with this identity — `registries[].identity`, not a
registry admin password. The registry has `adminUserEnabled: false`.

Deliberately **not** granted yet: App Configuration Reader on `appconfigoop`.
Nothing reads the store until Phase 7, which adds both that grant and the
container app's `configProviders` block.

## Occurrence partitioning and the split threshold

Occurrences share the `planId` partition with everything else, so loading one
repeatable's log is a cross-partition scan filtered in process, not a point read.
That is the right trade at v1: one container, one Bicep resource, one read path.

Recorded here so the decision is deliberate rather than discovered later:

> **Split when a single repeatable exceeds ~5,000 occurrences, or a plan exceeds
> ~50,000 objectives total.** At that point add a second container with partition
> key `/objectiveId` and move `occurrence` into it.

Revisit if the app is ever used for more than a handful of concurrent plans.

## Deferred architecture decisions

- **Additional data and messaging services:** no Postgres, Redis, Service Bus,
  or Event Grid is provisioned. The current Cosmos container remains the source
  of plan data; occurrence partitioning changes only if the threshold above is
  crossed. See [`PLAN.md`](PLAN.md) for the domain rationale.
- **Scheduled coaching:** on-demand coaching is the initial mode. The planned
  daily sweep uses a scale-to-zero Container Apps Job in Phase 8; it does not
  require a new Functions, queue, or event-bus workload. See
  [`PLAN.md`](PLAN.md#the-ai-coach).
- **App Configuration consumption:** the shared free-tier store is provisioned,
  but the app does not read it until Phase 7 adds the identity grant and
  hosting configuration integration.

## Conventions worth keeping

- **Names derive from `BASE_NAME`.** `rg-oop-<env>`, `rg-oop-shared`, `acroop`,
  `kv-oop-<env>`, `ca-oop-<env>`, all computed in `scripts/common.sh`. The plan
  names the groups explicitly, so `BASE_NAME=oop` is not a free choice.
- **Deployment names are unique per run** (`oop-dev-YYYYmmdd-HHMMSS`), because
  `az deployment sub create` names must be unique or history is overwritten.
- **Image tags carry that timestamp**, which is what mints a new Container Apps
  revision on each deploy. Re-pushing the floating `api:<env>` tag alone would
  change nothing, because Container Apps reacts to the image _string_.

## Application stack (as built)

### Monorepo layout (Nx, pnpm)

- `apps/` — frontends (Angular PWA + e2e)
- `libs/` — cross-cutting shared libs (TS: api-client, domain-types, ui)
- `bffs/` — BFFs (Azure Functions, C#, isolated worker, .NET 10) — communication layer for frontends
- `backends/` — backend domain + data (C# class libs: domain, data, tests)

### Frontend

- Angular 22 PWA (`apps/web`), standalone components, signals, new control flow, Angular Material, PWA service worker.
- API calls centralized in `libs/ts/api-client`, generated from the BFF OpenAPI spec.

### BFF

- Azure Functions isolated worker (.NET 10), REPR-style endpoints, OpenAPI exposed, Easy Auth stub middleware. Cosmos persistence is provided by `backends/data`.

### Skeleton API

- `api/` retains the Phase 1 FastAPI health/ready skeleton used by the
  Container Apps deployment scaffold. The .NET domain/data projects and Azure
  Functions BFF are the Phase 2/3 application stack; see the topic READMEs for
  their run instructions.

### Backend

- `backends/domain`: entities + pure rollup/scoring functions (xUnit).
- `backends/data`: Cosmos DB .NET SDK access (serverless).

### Tooling

- TS/JS: ESLint + Prettier; Angular ESLint; Vitest.
- C#: `dotnet format` + analyzers; xUnit.
- Scripts: shellcheck + bash -n. Bicep: az bicep format.
