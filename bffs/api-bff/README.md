# API BFF (C# Azure Functions, isolated, .NET 10)

## Scope

BFF exposing the domain via REPR endpoints; OpenAPI source for the TS client.
Product/API decisions belong in [`docs/PLAN.md`](../../docs/PLAN.md), and the
as-built backend architecture in [`docs/architecture.md`](../../docs/architecture.md).

**Owner:** API maintainers.

## Run and test

```bash
dotnet run --project bffs/api-bff/api-bff.csproj
dotnet test bffs/api-bff/api-bff.csproj
```
