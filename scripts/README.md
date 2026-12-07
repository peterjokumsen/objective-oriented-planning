# Scripts

## Scope

Deploy, teardown, cost-control and documentation-check scripts. Infrastructure
details are authoritative in [`docs/architecture.md`](../docs/architecture.md);
the teardown workflow setup is in
[`docs/CI_TEARDOWN.md`](../docs/CI_TEARDOWN.md).

**Owner:** Platform maintainers.

## Check

```bash
bash -n scripts/*.sh
shellcheck --severity=warning scripts/*.sh
./scripts/check-docs.sh
```
